// PROVES: real installation scope through production App authentication code.
// PAID-FAILURE: sanitized gateway errors alone cannot locate a provider mismatch.
// proven-at: candidate; emits only status codes and non-secret scope metadata.
package main

import (
 "context"
 "encoding/json"
 "net/http"
 "os"
 "time"
 "github.com/zeroemployeeorg/zero-employee/internal/delivery"
)

type statusTransport struct{}
func (statusTransport) RoundTrip(r *http.Request) (*http.Response,error) {
 response,err:=http.DefaultTransport.RoundTrip(r)
 if response!=nil { _=json.NewEncoder(os.Stdout).Encode(map[string]any{"provider_status":response.StatusCode}) }
 return response,err
}
type observingExchange struct{ base string }
func (x observingExchange) Exchange(ctx context.Context,jwt string,id int64,scope delivery.InstallationScope)(delivery.InstallationToken,string) {
 token,code:=(delivery.GitHubInstallationTokenExchanger{BaseURL:x.base,HTTPClient:&http.Client{Timeout:20*time.Second,Transport:statusTransport{}}}).Exchange(ctx,jwt,id,scope)
 _=json.NewEncoder(os.Stdout).Encode(map[string]any{"diagnostic":code,"repositories":token.Repositories,"permissions":token.Permissions,"credential_present":token.Token!=""})
 return token,code
}
func main(){
 if len(os.Args)!=2 { os.Exit(2) }
 profile,err:=delivery.LoadDocumentChangeProfile(os.Args[1],"rodriveracom/zero-employee")
 if err!=nil { _=json.NewEncoder(os.Stdout).Encode(map[string]any{"profile_diagnostic":err.Error()}); os.Exit(1) }
 ctx,cancel:=context.WithTimeout(context.Background(),30*time.Second); defer cancel()
 token,err:=delivery.ExchangeInstallationToken(ctx,profile.Identity,delivery.KeychainSecretSource{ServiceName:profile.KeychainService,AccountName:profile.KeychainAccount},observingExchange{profile.Identity.APIBaseURL},profile.Scope,time.Now().UTC())
 token.Token=""
 diagnostic:=""
 if err!=nil { diagnostic=err.Error() }
 _=json.NewEncoder(os.Stdout).Encode(map[string]any{"exact_scope_diagnostic":diagnostic})
 if err!=nil { os.Exit(1) }
}

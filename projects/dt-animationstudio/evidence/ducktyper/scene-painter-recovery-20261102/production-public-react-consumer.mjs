import {createRequire} from 'node:module';
import path from 'node:path';
import fs from 'node:fs';
import assert from 'node:assert/strict';
const root=process.cwd(),require=createRequire(path.join(root,'package.json'));
const React=require('react'),{renderToStaticMarkup}=require('react-dom/server');
const {createProductionBrandContext}=await import(require.resolve('@sa/brand-descriptor/production'));
const {ProductionBrandProvider,useProductionBrand}=await import(require.resolve('@sa/brand-descriptor/react'));
const descriptor={meta:{id:'fixture-a'},production:{version:1,brandId:'fixture-a',approved:true,approvalReference:'test-fixture-only',destinations:['fixture-a'],publicHosts:['example.test'],frameTreatment:'plain',fileBadge:false,frameLabels:{hook:'',intro:'',explainer:'',cta:'',cover:''},diagramTreatment:'fixture-diagram',treatments:['fixture-diagram'],backgrounds:['plain'],chrome:['none'],assets:['none']}};
const context=createProductionBrandContext(descriptor,{requestedBrand:'fixture-a',destinationBrand:'fixture-a',profileSha256:'a'.repeat(64)});
function Probe(){const value=useProductionBrand();assert.equal(value,context);return React.createElement('span',{'data-brand':value.brandId},value.destinationBrand);}
assert.throws(()=>renderToStaticMarkup(React.createElement(Probe)),/no resolved profile/);
assert.throws(()=>renderToStaticMarkup(React.createElement(ProductionBrandProvider,{context:{...context}},React.createElement(Probe))),/immutable resolved profile/);
assert.throws(()=>{context.policy.assets.push('foreign')},TypeError);
const markup=renderToStaticMarkup(React.createElement(ProductionBrandProvider,{context},React.createElement(Probe)));
assert.equal(markup,'<span data-brand="fixture-a">fixture-a</span>');
const result={result:'PASS',publicSubpaths:['@sa/brand-descriptor/production','@sa/brand-descriptor/react'],checks:['missing context refuses','unfrozen context refuses','nested policy is immutable','valid reviewed-profile-shaped fixture propagates exact context through real ReactSSR'],fixtureOnly:true,limits:'No real brand approval/profile/caller installation, native cast, scene renderer or visual acceptance.'};fs.writeFileSync('/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/scene-painter-recovery-20261102/production-public-react-consumer.json',JSON.stringify(result,null,2)+'\n');console.log(JSON.stringify(result));

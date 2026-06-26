<GlobalFunctions>
  <SqlQueryUnified
    id="query_manufacturers"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isImported={true}
    playgroundQueryName="manufacturers_get"
    playgroundQueryUuid="ac4c7118-0d8f-4c85-8a31-ab8c770e708f"
    query={include("./lib/query_manufacturers.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.52.1"
    transformer="// Query results are available as the `data` variable
return data"
    warningCodes={[]}
  />
  <State id="manufacturerID" value="null" />
</GlobalFunctions>

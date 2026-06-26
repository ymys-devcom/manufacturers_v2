<Screen
  id="list"
  _customShortcuts={[]}
  _hashParams={[]}
  _order={0}
  _searchParams={[]}
  browserTitle=""
  title="Manufactures"
  urlSlug="list"
  uuid="5c105f07-9872-4e8d-acfa-fd1644ca7696"
>
  <JavascriptQuery
    id="onAddNew"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    notificationDuration={4.5}
    query={include("../lib/onAddNew.js", "string")}
    resourceName="JavascriptQuery"
    showFailureToaster={false}
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <Frame
    id="$main"
    enableFullBleed={false}
    isHiddenOnDesktop={false}
    isHiddenOnMobile={false}
    padding="8px 12px"
    sticky={null}
    type="main"
  >
    <Module
      id="mainmenu1"
      margin="0"
      name="mainmenu"
      pageUuid="50d452ce-f68c-11ee-ac70-d7553e1d679c"
    />
    <Include src="./mn.rsx" />
  </Frame>
</Screen>

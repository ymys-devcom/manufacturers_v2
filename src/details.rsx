<Screen
  id="details"
  _customShortcuts={[]}
  _hashParams={[]}
  _order={0}
  _searchParams={[]}
  browserTitle=""
  title="details"
  urlSlug="manufacturer"
  uuid="28dc8247-9e8b-445c-9da9-d6466d666e3d"
>
  <SqlQueryUnified
    id="query_manufacturer_addupdate"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    importedQueryInputs={{
      ordered: [
        { MetaDescriptionTag: "{{ metaDescriptionTagInput.value }}" },
        { LogoFile: "{{ tempLogo.value }}" },
        {
          SEOText1:
            '{{ textSEOTextHTMLClean.value != "" ? textSEOTextHTMLClean.value : null }}',
        },
        { ShowRank: "{{ showRankInput.value }}" },
        { DisplayOnMainPage: "{{ displayOnMainPageInput.value }}" },
        { Keywords: "{{ keywordsInput.value }}" },
        { WarrantyTerms: "{{ warrantyTermsInput.value }}" },
        { Name: "{{ nameInput.value }}" },
        { ManufacturerID: "{{ manufacturerID.value }}" },
        { NewFlag: "{{ newFlagInput.value }}" },
        { Banner: "{{ tempBanner.value }}" },
        { ShowManufacturer: "{{ showManufacturerInput.value }}" },
        { LastChangeUser: "{{ current_user.fullName }}" },
        { AGDUrl: "{{ agdURLInput.value }}" },
        { SEONoIndex: "{{ _.toString(seoNoIndex.value).toUpperCase() }}" },
        { LastChangeDate: "{{ new Date() }}" },
        { ParentManufacturerID: "{{ parentManufacturerIDInput.value }}" },
        { ShortBrandName: "{{ shortBrandNameInput.value }}" },
        { AvailableToDealers: "{{ availableToDealersInput.value }}" },
        { X3YBrandCode: "{{ X3YBrandCodeInput.value }}" },
        { Country: "{{ countryInput.value }}" },
        { Title: "{{ titleInput.value }}" },
        {
          HomePageHTML:
            '{{ textHomePageHTMLClean.value != "" ? textHomePageHTMLClean.value : null }}',
        },
        { AutoOverride: "{{ autoOverride.value }}" },
        { PageHeader: "{{ pageHeaderInput.value }}" },
        { ManufacturerURL: "{{ manufacturerURLInput.value }}" },
      ],
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="manufacturer_update"
    playgroundQueryUuid="e653defc-f58b-4991-940f-86dd92885488"
    query={include("../lib/query_manufacturer_addupdate.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.52.1"
    runWhenModelUpdates={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    warningCodes={[]}
  >
    <Event
      id="cad120ba"
      event="success"
      method="trigger"
      params={{ ordered: [] }}
      pluginId="query_manufacturers"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="8165897e"
      event="success"
      method="setHidden"
      params={{ ordered: [] }}
      pluginId="drawerFrame1"
      type="widget"
      waitMs="0"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <RESTQuery
    id="query_image_upload_pyr"
    body={
      '[{"key":"imageFile","value":"{{ file }}","operation":"binary"},{"key":"targetDirectory","value":"{{ subfolder }}","operation":"text"},{"key":"brandCode","value":"{{ brandCode }}","operation":"text"}]'
    }
    bodyType="form-data"
    importedQueryInputs={{
      ordered: [
        { file: "{{ file }}" },
        { subfolder: "{{ folder }}" },
        { brandCode: "0" },
      ],
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="pyr_image_upload"
    playgroundQueryUuid="667258d8-a4b1-4589-855e-4f2d99cf2f36"
    query="image-upload?"
    resourceDisplayName="PYR API Global"
    resourceName="d4fb2736-2940-4638-a099-d72cbb67ecd9"
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    type="POST"
  />
  <SqlQueryUnified
    id="query_category_pages"
    importedQueryInputs={{
      ordered: [{ ManufacturerID: "{{ manufacturerID.value }}" }],
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="manufacturer_category_pages_get"
    playgroundQueryUuid="b3945b2d-e860-4af9-968a-fdaf649c9855"
    query={include("../lib/query_category_pages.sql", "string")}
    resourceDisplayName="PYR_Database - read-only"
    resourceName="4fd46978-1b15-4736-a12b-45468dc5aed9"
    retoolVersion="3.114.13"
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <SqlQueryUnified
    id="query_categories"
    importedQueryInputs={{ ordered: [{ BrandCode: "0" }] }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="lookup_service_categories"
    playgroundQueryUuid="813266cd-d047-4568-bcb1-c13c222118df"
    query={include("../lib/query_categories.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <SqlQueryUnified
    id="query_category_attributes_addupdate"
    importedQueryInputs={{
      ordered: [
        { ManufacturerID: "{{ manufacturerID.value }}" },
        { CategoryID: "{{ selectCategory.value }}" },
        {
          CanonicalURL:
            '{{ textCanonicalURL.value != "" ? textCanonicalURL.value : null }}',
        },
        {
          MetaDescription:
            '{{ textMetaDescription.value != "" ? textMetaDescription.value : null }}',
        },
        {
          MetaTitle:
            '{{ textMetaTitle.value != "" ? textMetaTitle.value : null }}',
        },
        {
          PageName:
            '{{ textPageName.value != "" ? textPageName.value : null }}',
        },
        {
          SEOFriendlyText:
            '{{ seoFriendlyText.value != "" ? seoFriendlyText.value : null }}',
        },
        { ShowCategoryLink: "{{ isShowCategoryLink.value }}" },
      ],
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="manufacturer_category_attributes_addupdate"
    playgroundQueryUuid="d1433790-d349-4476-a0db-9d3529ff4b2f"
    query={include("../lib/query_category_attributes_addupdate.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <SqlQueryUnified
    id="query_category_attributes_delete"
    confirmationMessage="Are you sure you want to delete this Category?"
    importedQueryInputs={{
      ordered: [
        { ManufacturerID: "{{ mfrID }}" },
        { CategoryID: "{{ categoryID }}" },
      ],
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="manufacturer_category_attributes_delete"
    playgroundQueryUuid="bf9b60d5-eccc-4f08-bbc5-62a6793a8893"
    query={include("../lib/query_category_attributes_delete.sql", "string")}
    requireConfirmation={true}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <State
    id="manufacturer"
    value="{{ manufacturerID.value == null ? null : formatDataAsArray(query_manufacturers.data).find(m => m.ManufacturerID == manufacturerID.value) }}"
  />
  <State id="isLoading" value="false" />
  <State id="tempLogo" value="{{ manufacturer.value.LogoFile }}" />
  <State id="tempBanner" value="{{ manufacturer.value.Banner }}" />
  <State id="currentCategoryPage" />
  <JavascriptQuery
    id="saveManufacturer"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("../lib/saveManufacturer.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="init"
    notificationDuration={4.5}
    query={include("../lib/init.js", "string")}
    resourceName="JavascriptQuery"
    runWhenPageLoads={true}
    showSuccessToaster={false}
  />
  <Include src="./modalCategoryPage.rsx" />
  <Include src="./modalFrame1.rsx" />
  <Include src="./modalFrame2.rsx" />
  <Frame
    id="$main2"
    enableFullBleed={false}
    isHiddenOnDesktop={false}
    isHiddenOnMobile={false}
    padding="8px 12px"
    sticky={null}
    type="main"
  >
    <Module
      id="mainmenu2"
      margin="0"
      name="mainmenu"
      pageUuid="50d452ce-f68c-11ee-ac70-d7553e1d679c"
    />
    <Breadcrumbs
      id="breadcrumbs1"
      itemMode="static"
      marginType="normal"
      value="{{ retoolContext.appUuid }}"
    >
      <Option
        id="c490c"
        appTarget="ab0b1920-e32c-11ef-b9e1-d781f1bbc479"
        disabled={false}
        iconPosition="left"
        itemType="custom"
        label="Manufacturers"
      >
        <Event
          id="3dad7bbe"
          event="click"
          method="openPage"
          params={{
            ordered: [
              { pageName: "list" },
              { options: { ordered: [{ persistUrlParams: true }] } },
            ],
          }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </Option>
      <Option
        id="be7ce"
        disabled={false}
        iconPosition="left"
        itemType="custom"
        label="Manufacturer"
      />
      <Event
        id="cf6f0791"
        event="click"
        method="openApp"
        params={{
          ordered: [
            { uuid: "cc50973a-58a9-11ef-9cb0-87e03f65eba2" },
            {
              options: {
                ordered: [
                  {
                    queryParams: [
                      { ordered: [{ key: "_embed" }, { value: "true" }] },
                    ],
                  },
                ],
              },
            },
          ],
        }}
        pluginId=""
        targetId="c9776"
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Breadcrumbs>
    <Spacer id="spacer3" marginType="normal" />
    <Container
      id="container26"
      _gap="0px"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
      style={{ ordered: [{ background: "canvas" }] }}
    >
      <Header>
        <Text
          id="containerTitle57"
          value="#### Container title"
          verticalAlign="center"
        />
      </Header>
      <View id="21af8" viewKey="View 1">
        <Button
          id="button21"
          disabled="{{ isLoading.value || form.invalid }}"
          text="Save"
        >
          <Event
            id="363dafcd"
            event="click"
            method="trigger"
            params={{ ordered: [] }}
            pluginId="saveManufacturer"
            type="datasource"
            waitMs="0"
            waitType="debounce"
          />
        </Button>
        <Text
          id="textMfrName"
          marginType="normal"
          value={
            '## {{ manufacturerID.value > 0 ? query_manufacturers.data.Name[query_manufacturers.data.ManufacturerID.indexOf(manufacturerID.value)] : "New Manufacturer" }}'
          }
          verticalAlign="center"
        />
        <Text
          id="textMfrID"
          heightType="fill"
          marginType="normal"
          style={{
            fontSize: "h6Font",
            fontWeight: "h6Font",
            fontFamily: "h6Font",
            color: "surfaceSecondaryBorder",
          }}
          value={
            '{{ manufacturerID.value > 0 ? "> " + manufacturerID.value : "" }}'
          }
          verticalAlign="center"
        />
      </View>
    </Container>
    <Spacer id="spacer12" marginType="normal" />
    <Form
      id="form"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      hoistFetching={true}
      margin="0"
      padding="0"
      requireValidation={true}
      resetAfterSubmit={true}
      showBody={true}
    >
      <Header>
        <Text id="formTitle1" value="#### Form title" verticalAlign="center" />
      </Header>
      <Body>
        <Include src="./container14.rsx" />
      </Body>
      <Footer>
        <Button
          id="formButton1"
          submit={true}
          submitTargetId="form"
          text="Submit"
        />
      </Footer>
    </Form>
    <Spacer id="spacer11" />
    <Container
      id="container27"
      _gap="0px"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
      style={{ ordered: [{ background: "canvas" }] }}
    >
      <Header>
        <Text
          id="containerTitle58"
          value="#### Container title"
          verticalAlign="center"
        />
      </Header>
      <View id="21af8" viewKey="View 1">
        <Button
          id="button40"
          disabled="{{ isLoading.value || form.invalid }}"
          text="Save"
        >
          <Event
            id="84066ba5"
            event="click"
            method="trigger"
            params={{ ordered: [] }}
            pluginId="saveManufacturer"
            type="datasource"
            waitMs="0"
            waitType="debounce"
          />
        </Button>
      </View>
    </Container>
    <Spacer id="spacer35" />
    <Container
      id="container24"
      _gap="0px"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
      style={{ ordered: [{ background: "canvas" }] }}
    >
      <Header>
        <Text
          id="containerTitle56"
          value="#### Container title"
          verticalAlign="center"
        />
      </Header>
      <View id="e40c7" viewKey="View 1">
        <Link
          id="link9"
          marginType="normal"
          text="Cancel and go Back"
          textSize="default"
        >
          <Event
            id="b1271bc7"
            event="click"
            method="openPage"
            params={{
              ordered: [
                { pageName: "list" },
                { options: { ordered: [{ persistUrlParams: true }] } },
              ],
            }}
            pluginId=""
            type="util"
            waitMs="0"
            waitType="debounce"
          />
        </Link>
        <Text
          id="text42"
          horizontalAlign="right"
          style={{ ordered: [{ color: "surfaceSecondaryBorder" }] }}
          value={
            'Last Changed {{ manufacturer.value.LastChangeDate != null ? moment(manufacturer.value.LastChangeDate).format("M/D/YYYY h:mm A") : ""}} by {{ manufacturer.value.LastChangeUser }}'
          }
          verticalAlign="center"
        />
      </View>
    </Container>
  </Frame>
</Screen>

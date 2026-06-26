<Container
  id="containerSmallImage"
  _gap="0px"
  _type="stack"
  footerPadding="4px 12px"
  headerPadding="0"
  hoistFetching={true}
  margin="0"
  padding="0"
  showBody={true}
  showBorder={false}
  showFooter="false"
  showHeader={true}
>
  <Header>
    <Text id="containerTitle60" value="**Icon**" verticalAlign="center" />
  </Header>
  <View id="e40c7" viewKey="View 1">
    <Image
      id="imageLogo"
      heightType="fixed"
      horizontalAlign="center"
      src={
        '{{(urlparams.href.startsWith("https://admin-uat.pyrworkshop.com") ? "https://uat.pyrworkshop.com/images/manufacturers/" : "https://pyramydair.com/images/manufacturers/") +  (/*manufacturerID.value == null || */tempLogo.value == null || tempLogo.value == "" ? "none.png" : tempLogo.value)}}'
      }
      style={{ ordered: [{ borderColor: "surfaceSecondaryBorder" }] }}
    >
      <Event
        id="d295d6b4"
        enabled="{{  tempLogo.value != null}}"
        event="click"
        method="openUrl"
        params={{
          ordered: [
            {
              url: '{{ (urlparams.href.startsWith("https://admin-uat.pyrworkshop.com") ? "https://uat.pyrworkshop.com/images/manufacturers/" : "https://pyramydair.com/images/manufacturers/") + (manufacturerID.value == null || tempLogo.value == null || tempLogo.value == "" ? "none.png" : tempLogo.value) }}',
            },
          ],
        }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Image>
    <FileDropzone
      id="fileLogo"
      _isUpgraded={true}
      accept="['jpg', 'jpeg,' 'png']"
      appendNewSelection={true}
      iconBefore="bold/programming-browser-search"
      label=""
      labelPosition="top"
      maxCount="1"
      maxSize="500kb"
      placeholder="Select or drag and drop"
    >
      <Event
        id="9978ae71"
        event="change"
        method="run"
        params={{
          ordered: [
            {
              src: 'if (fileLogo.value.length == 0 || fileLogo.invalid) {\n  tempLogo.setValue(manufacturer.value.LogoFile);\n} else {\n    query_image_upload_pyr.trigger({\n      additionalScope: {\n        file: fileLogo.value[0],\n        brand: 0,\n        folder: "/manufacturers"\n      },\n      onSuccess: function (data) {\n        console.log(data);\n        imageLogo.setImageUrl("");\n        tempLogo.setValue(fileLogo.value[0].name);\n      },\n      onFailure: function (error) {\n        utils.showNotification({title: "Image not uploaded", notificationType: "error"});\n      }\n    });\n  //}\n}',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </FileDropzone>
  </View>
  <Footer>
    <ProgressCircle
      id="progressCircle3"
      horizontalAlign="center"
      indeterminate={true}
      value={60}
    />
    <Text
      id="text45"
      heightType="fixed"
      style={{ ordered: [{ color: "danger" }] }}
      value="**AGD images may take a few minutes to appear**"
      verticalAlign="center"
    />
  </Footer>
</Container>

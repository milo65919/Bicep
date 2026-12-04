@allowed( [
  'dev'
  'test'
  'prod'
])

param environment string

/*Param information for the virtual network*/
param location string = resourceGroup().location
param vnetAddressPrefix string = '10.10.0.0/16'

/*Param information for the different subnets*/
param webSubnetAddressPrefix string 
param applicationSubnetAddressPrefix string 
param dataSubnetAddressPrefix string 




resource virtualNetwork 'Microsoft.Network/virtualNetworks@2026-03-01' = {
  name: 'vnet-contoso-${environment}'
  location: location
  properties: {
    addressSpace: {
      addressPrefixes: [
        vnetAddressPrefix
       ]
     }
   }
   resource webSubnet 'subnets' = {
     name: 'snet-web'
     properties: {
        addressPrefix: webSubnetAddressPrefix
     }
   }
   resource applicationSubnet 'subnets' = {
     name: 'snet-app'
     properties: { 
      addressPrefix: applicationSubnetAddressPrefix
     }
   }
   resource dataSubnet 'subnets' = {
     name: 'snet-data'
     properties: {
        addressPrefix: dataSubnetAddressPrefix
     }
   }
}

output vnetId string = virtualNetwork.id
output webSubnetId string = virtualNetwork::webSubnet.id
output applicationSubnetId string = virtualNetwork::applicationSubnet.id
output dataSubnetID string = virtualNetwork::dataSubnet.id

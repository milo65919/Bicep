param location string = resourceGroup().location
param vnetName string = 'vnet-contoso-dev'


resource virtualNetwork 'Microsoft.Network/virtualNetworks@2026-03-01' = {
  name: vnetName
  location: location
  properties: {
    addressSpace: {
      addressPrefixes: [
        '10.10.0.0/16'
       ]
     }
   }
   resource webSubent 'subnets' = {
     name: 'snet-web'
     properties: {
        addressPrefix: '10.10.1.0/24'
     }
   }
   resource applicationSubnet 'subnets' = {
     name: 'snet-app'
     properties: { 
      addressPrefix: '10.10.2.0/24' 
     }
   }
   resource dataSubnet 'subnets' = {
     name: 'snet'
     properties: {
        addressPrefix:'10.10.3.0/24'
     }
   }
}


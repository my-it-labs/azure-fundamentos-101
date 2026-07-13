@description('Resource group del curso Azure 101')
param location string
param labPrefix string

targetScope = 'subscription'

resource rg 'Microsoft.Resources/resourceGroups@2024-03-01' = {
  name: '${labPrefix}-rg'
  location: location
  tags: {
    course: 'azure-fundamentos-101'
    environment: 'lab'
  }
}

output resourceGroupName string = rg.name

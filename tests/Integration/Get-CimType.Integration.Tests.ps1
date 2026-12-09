BeforeAll {
    Import-Module -Name DscBuildHelpers -Force
}

Describe 'Get-CimType' -Tags FunctionalQuality {

    It 'Uses the DscResourceName parameter for the lookup' {
        InModuleScope DscBuildHelpers {
            $allDscResourcePropertiesTable = @{ 'TestResource-TestProperty' = 'MSFT_TestType' }

            # A different $ResourceName in the calling scope must not change the result.
            $ResourceName = 'OtherResource'

            Get-CimType -DscResourceName 'TestResource' -PropertyName 'TestProperty' | Should -Be 'MSFT_TestType'
        }
    }

    It 'Returns nothing for a property that is not a CIM type' {
        InModuleScope DscBuildHelpers {
            $allDscResourcePropertiesTable = @{ 'TestResource-TestProperty' = 'MSFT_TestType' }

            Get-CimType -DscResourceName 'TestResource' -PropertyName 'UnknownProperty' | Should -BeNullOrEmpty
        }
    }
}

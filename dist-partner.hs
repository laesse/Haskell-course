import Data.List
import Data.Map

data DistributionPartner
  = DistributionPartner {name :: String, parent :: DistributionPartner}
  | Agency {name :: String}
  deriving (Show, Eq, Ord)

agency1 = Agency "Winterthur"

agency2 = Agency "Züri"

agency3 = Agency "Dorf"

myDistPartners =
  [ DistributionPartner "Alfred" agency1,
    DistributionPartner "Beford" agency1,
    DistributionPartner "Charlie" agency2,
    DistributionPartner "Dilbert" agency3,
    DistributionPartner "Ella" agency1,
    DistributionPartner "Frank" agency1,
    DistributionPartner "George" agency2,
    DistributionPartner "Harald" agency2,
    DistributionPartner "Inge" agency2,
    DistributionPartner "Julia" agency2,
    DistributionPartner "Karl" agency3,
    DistributionPartner "Larry" agency3,
    DistributionPartner "Milton" agency3,
    DistributionPartner "Nina" agency3,
    DistributionPartner "Oscar" agency1,
    DistributionPartner "Perry" agency2,
    DistributionPartner "Quentin" agency3,
    DistributionPartner "Roman" agency1,
    DistributionPartner "Sara" agency2,
    DistributionPartner "Tamara" agency2,
    DistributionPartner "Ulrich" agency2,
    DistributionPartner "Viktor" agency3,
    DistributionPartner "William" agency3,
    DistributionPartner "Xaviar" agency1,
    DistributionPartner "Yankee" agency2,
    DistributionPartner "Zoro" agency1,
    agency1,
    agency2,
    agency3
  ]

isAgency (Agency _) = True
isAgency _ = False

isNotAgency = not . isAgency

groupByAgency :: [DistributionPartner] -> Map DistributionPartner [DistributionPartner]
groupByAgency distPartners = groupByAgency_ (Data.List.filter (not . isAgency) distPartners) (fromList $ getAgencies distPartners)
  where
    getAgencies :: [DistributionPartner] -> [(DistributionPartner, [DistributionPartner])]
    getAgencies dps = Data.List.map (\dp -> (dp, [])) $ Data.List.filter isAgency dps

    groupByAgency_ :: [DistributionPartner] -> Map DistributionPartner [DistributionPartner] -> Map DistributionPartner [DistributionPartner]
    groupByAgency_ [] acc = acc
    groupByAgency_ ((DistributionPartner name parent) : dps) acc = groupByAgency_ dps $ (adjust (dp :) parent acc)
      where
        dp = (DistributionPartner name parent)

{-# LANGUAGE CPP #-}
{-# LANGUAGE MultiParamTypeClasses #-}

import Text.PrettyBy
import Text.PrettyBy.Internal (DefaultPrettyBy (..))

data ConstConfig

#if MIN_VERSION_base(4,22,0)
instance Show a => NonDefaultPrettyBy ConstConfig (PrettyAny a)
#else
instance DefaultPrettyBy ConstConfig (PrettyAny a) => NonDefaultPrettyBy ConstConfig (PrettyAny a)
#endif

main :: IO ()
main = putStrLn "Hello, Haskell!"

{-# LANGUAGE BangPatterns #-}

import Control.Exception (evaluate)
import Data.Int (Int64)
import GHC.Clock (getMonotonicTimeNSec)
import Text.Printf (printf)

sumRange :: Int64 -> Int64
sumRange limit = go 1 0 0
  where
    blockSize = 1000000000000
    go !index !remainder !completed
      | index > limit = completed + remainder
      | next >= blockSize = go (index + 1) (next - blockSize) (completed + blockSize)
      | otherwise = go (index + 1) next completed
      where
        next = remainder + index

main :: IO ()
main = do
  start <- getMonotonicTimeNSec
  total <- evaluate (sumRange 100000000)
  finish <- getMonotonicTimeNSec
  let seconds = fromIntegral (finish - start) / 1000000000 :: Double
  printf "==========================\nHaskell\n%d\n%.9f\n" total seconds

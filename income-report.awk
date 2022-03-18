BEGIN       {total=0; count=0}
/SALARY/    {split($0, inp, ",")
             count++
             total+=inp[6]} 
END         {print("total: " total ", count: " count)}

select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  subq_0.c1 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  74 as c5, 
  subq_0.c0 as c6, 
  coalesce(subq_0.c0,
    subq_0.c0) as c7, 
  subq_0.c1 as c8
from 
  (select  
        ref_1.student_id4 as c0, 
        ref_0.student_id3 as c1
      from 
        students as ref_0
          right join students3 as ref_1
          on (ref_0.student_id3 = ref_1.student_id4 )
      where ref_1.student_id4 <=
-- 1909757532
 case when ref_1.xxxxxxxx &
-- 1645722402
 77 then ref_1.ttt else ref_1.ttt end
          ) as subq_0
where case when subq_0.c1 is NULL then UUID_TO_BIN
-- 1993393988
(
      null,
      coalesce(case when null &&
-- 1885699776
 null then nullif(null,
            null) else nullif(null,
            null) end
          ,
        (select xxxxxxxx from students3)
          )) else UUID_TO_BIN
-- 1993393988
(
      null,
      coalesce(case when null &&
-- 1885699776
 null then nullif(null,
            null) else nullif(null,
            null) end
          ,
        (select xxxxxxxx from students3)
          )) end
     <
-- 1959367596
 case when VALUES
-- 1774706704
(
        subq_0.c1) <
-- 73333996
 coalesce((select xxxxxxxx from students3)
          ,
        (select xxxxxxxx from students3)
          ) then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
    
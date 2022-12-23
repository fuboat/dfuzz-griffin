select  
  subq_0.c0 as c0, 
  coalesce(subq_0.c0,
    subq_0.c0) as c1, 
  subq_0.c1 as c2
from 
  (select  
        ref_4.student_id as c0, 
        case when (ref_0.student_id2 &&
-- 8308457
 ref_1.ttt) 
            and ((1=1)) then 12 else 12 end
           as c1
      from 
        students as ref_0
                right join students3 as ref_1
                on (ref_1.xxxxxxxx AND
-- 639464588
 ref_1.ttt)
              inner join students as ref_2
              on ((1=1))
            left join students3 as ref_3
            on (ref_3.ttt %
-- 133319862
 ref_1.xxxxxxxx)
          inner join students as ref_4
                left join students3 as ref_5
                  right join students3 as ref_6
                  on ((1=1))
                on (ref_5.ttt &
-- 1779165525
 ref_6.xxxxxxxx)
              left join students as ref_7
              on ((ref_6.xxxxxxxx *
-- 1246951700
 ref_6.ttt) 
                  or (ref_5.xxxxxxxx >=
-- 61816864
 ref_6.student_id4))
            left join students3 as ref_8
              left join students3 as ref_9
              on (ref_8.xxxxxxxx is NULL)
            on ((ref_8.xxxxxxxx <
-- 1387508863
 ref_4.student_id3) 
                or (ref_5.xxxxxxxx *
-- 333883724
 ref_8.xxxxxxxx))
          on (ref_9.ttt MOD
-- 961820431
 ref_5.xxxxxxxx)
      where ref_5.ttt *
-- 1912266717
 ref_6.student_id4) as subq_0
where power
-- 1754891281
(
    coalesce(nullif(nullif(case when (select xxxxxxxx from students3)
                 !=
-- 84538075
 subq_0.c0 then null else null end
            ,
          (select xxxxxxxx from students3)
            ),
        case when (select ttt from students3)
               /
-- 145723190
 (select xxxxxxxx from students3)
               then case when (select ttt from students3)
                 |
-- 1150724923
 (select xxxxxxxx from students3)
                 then null else null end
             else case when (select ttt from students3)
                 |
-- 1150724923
 (select xxxxxxxx from students3)
                 then null else null end
             end
          ),
      (select xxxxxxxx from students3)
        ),
    case when EXISTS (
        select  
            ref_10.student_id4 as c0, 
            subq_0.c1 as c1
          from 
            students3 as ref_10
          where ((1<>1)) 
            or (ref_10.ttt is not NULL)) then case when null <
-- 1016835481
 null then case when subq_0.c1 is NULL then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when subq_0.c1 is NULL then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
         else case when null <
-- 1016835481
 null then case when subq_0.c1 is NULL then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when subq_0.c1 is NULL then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
         end
      ) |
-- 2038661606
 VALUES
-- 1221626687
(
    subq_0.c1)
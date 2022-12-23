select  
  subq_1.c0 as c0, 
  nullif(case when subq_1.c1 is NULL then subq_1.c1 else subq_1.c1 end
      ,
    case when EXISTS (
        select  
            ref_6.student_id4 as c0, 
            subq_1.c0 as c1
          from 
            students3 as ref_6
          where ref_6.xxxxxxxx <=
-- 188213258
 ref_6.ttt) then subq_1.c1 else subq_1.c1 end
      ) as c1, 
  subq_1.c2 as c2, 
  subq_1.c2 as c3, 
  BENCHMARK
-- 1934392735
(
    coalesce(subq_1.c0,
      case when null <
-- 2027907669
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
        ),
    null) as c4, 
  subq_1.c2 as c5, 
  subq_1.c2 as c6, 
  subq_1.c1 as c7, 
  subq_1.c2 as c8, 
  subq_1.c0 as c9, 
  subq_1.c0 as c10
from 
  (select  
        ref_2.ttt as c0, 
        VALUES
-- 893920964
(
          ref_2.xxxxxxxx) as c1, 
        case when null &&
-- 1610120709
 ref_2.ttt then ref_3.student_id2 else ref_3.student_id2 end
           as c2
      from 
        students3 as ref_0
              right join students as ref_1
              on (ref_0.xxxxxxxx <
-- 1789376348
 ref_0.xxxxxxxx)
            right join students3 as ref_2
              left join students as ref_3
              on (ref_3.student_id2 AND
-- 1315209188
 ref_2.xxxxxxxx)
            on (ref_0.student_id4 = ref_2.student_id4 )
          right join (select  
                36 as c0, 
                ref_4.student_id3 as c1, 
                ref_4.student_id2 as c2, 
                5 as c3, 
                ref_4.student_id2 as c4, 
                67 as c5, 
                (select xxxxxxxx from students3)
                   as c6, 
                ref_5.xxxxxxxx as c7
              from 
                students as ref_4
                  right join students3 as ref_5
                  on ((ref_5.ttt MOD
-- 1402961682
 null) 
                      and (ref_5.student_id4 >
-- 446340713
 null))
              where ref_5.ttt |
-- 1905241081
 ref_4.student_id) as subq_0
          on (ref_0.xxxxxxxx %
-- 42999170
 ref_0.ttt)
      where ref_2.ttt AND
-- 212251746
 ref_2.ttt) as subq_1
where subq_1.c0 |
-- 19485054
 case when case when subq_1.c2 is NULL then subq_1.c1 else subq_1.c1 end
         ^
-- 1302539390
 YEARWEEK
-- 758479703
(
        subq_1.c0,
        null) then (select ttt from students3)
       else (select ttt from students3)
       end
    
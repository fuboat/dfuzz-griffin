select  
  case when ref_0.student_id2 /
-- 2103318776
 null then subq_1.c0 else subq_1.c0 end
     as c0, 
  ref_0.student_id as c1
from 
  students as ref_0
    right join (select  
          subq_0.c4 as c0, 
          subq_0.c4 as c1
        from 
          (select  
                ref_2.student_id4 as c0, 
                ref_2.student_id4 as c1, 
                (select student_id from students)
                   as c2, 
                ref_2.student_id4 as c3, 
                ref_2.ttt as c4, 
                ref_1.student_id3 as c5, 
                ref_2.xxxxxxxx as c6, 
                ref_1.student_id3 as c7, 
                ref_2.student_id4 as c8
              from 
                students as ref_1
                  inner join students3 as ref_2
                  on (73 &
-- 752392754
 (select student_id4 from students3)
                        )
              where ref_2.student_id4 is not NULL) as subq_0
        where subq_0.c4 <=
-- 1977648522
 subq_0.c6) as subq_1
    on (subq_1.c1 |
-- 262692685
 ref_0.student_id2)
where (VALUES
-- 1001271361
(
      subq_1.c1) ^
-- 1388391521
 case when (1=1) then coalesce(IS_IPV6
-- 1063641238
(
          subq_1.c1),
        null) else coalesce(IS_IPV6
-- 1063641238
(
          subq_1.c1),
        null) end
      ) 
  or (null *
-- 350322227
 nullif(case when ref_0.student_id2 %
-- 137806862
 (select xxxxxxxx from students3)
             then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ,
      case when (1<>1) then null else null end
        ))
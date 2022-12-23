select  
  concat
-- 2024125247
(
    (select xxxxxxxx from students3)
      ) as c0, 
  case when subq_2.c0 is not NULL then 9 else 9 end
     as c1, 
  coalesce(subq_2.c0,
    50) as c2, 
  (select xxxxxxxx from students3)
     as c3, 
  subq_0.c1 as c4, 
  35 as c5, 
  (select student_id4 from students3)
     as c6, 
  (select student_id3 from students)
     as c7, 
  ref_6.student_id4 as c8
from 
  (select  
            ref_0.student_id as c0, 
            ref_0.student_id2 as c1
          from 
            students as ref_0
          where ((1<>1)) 
            and ((select xxxxxxxx from students3)
                 %
-- 167290798
 null)) as subq_0
      left join students3 as ref_1
        inner join (select  
              ref_2.student_id as c0
            from 
              students as ref_2
            where ref_2.student_id >=
-- 1730146209
 (select ttt from students3)
                ) as subq_1
        on (ref_1.student_id4 = subq_1.c0 )
      on (ref_1.xxxxxxxx <>
-- 302114927
 ref_1.ttt)
    inner join (select  
            ref_4.student_id3 as c0
          from 
            students3 as ref_3
              inner join students as ref_4
              on (ref_3.xxxxxxxx %
-- 167290798
 ref_3.xxxxxxxx)
          where EXISTS (
            select  
                ref_4.student_id as c0, 
                ref_3.xxxxxxxx as c1
              from 
                students as ref_5
              where (1<>1))) as subq_2
      right join students3 as ref_6
      on ((1=1))
    on ((((ref_1.ttt >
-- 519614992
 ref_1.ttt) 
            or (ref_6.ttt <
-- 1389411577
 ref_1.ttt)) 
          and (subq_0.c1 ^
-- 286313656
 ref_1.ttt)) 
        and (subq_2.c0 %
-- 544995073
 VALUES
-- 245782491
(
            ref_1.xxxxxxxx)))
where ref_1.xxxxxxxx !=
-- 992174309
 ref_6.xxxxxxxx
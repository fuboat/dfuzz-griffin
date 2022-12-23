select  
  subq_0.c2 as c0, 
  subq_0.c3 as c1, 
  39 as c2, 
  (select ttt from students3)
     as c3, 
  subq_0.c2 as c4, 
  case when (select xxxxxxxx from students3)
         MOD
-- 1221117890
 case when subq_0.c3 is not NULL then null else null end
         then subq_0.c3 else subq_0.c3 end
     as c5, 
  subq_0.c1 as c6, 
  concat
-- 916219499
(
    (select student_id4 from students3)
      ,
    subq_0.c1) as c7
from 
  (select  
        VALUES
-- 1664185582
(
          ref_4.student_id) as c0, 
        (select student_id2 from students)
           as c1, 
        ref_0.student_id4 as c2, 
        ref_0.student_id4 as c3
      from 
        students3 as ref_0
              inner join students3 as ref_1
              on (ref_0.ttt = ref_1.ttt )
            right join students3 as ref_2
              right join students as ref_3
              on (ref_2.student_id4 is NULL)
            on ((1<>1))
          right join students as ref_4
          on (ref_1.student_id4 = ref_4.student_id )
      where (ref_1.ttt <=
-- 260583252
 ref_4.student_id3) 
        and ((select xxxxxxxx from students3)
             <=
-- 772717349
 ref_3.student_id2)) as subq_0
where ((EXISTS (
      select  
          ref_6.student_id as c0, 
          ref_6.student_id2 as c1, 
          subq_0.c3 as c2
        from 
          students as ref_6
        where EXISTS (
          select  
              ref_8.student_id2 as c0
            from 
              students as ref_7
                inner join students as ref_8
                on (ref_7.student_id2 = ref_8.student_id )
            where ref_7.student_id MOD
-- 1944378903
 (select xxxxxxxx from students3)
                ))) 
    and (coalesce(nullif(subq_0.c0,
          subq_0.c0),
        subq_0.c0) *
-- 98666793
 subq_0.c0)) 
  or ((((subq_0.c3 is NULL) 
        or (((null <>
-- 1224406045
 subq_0.c0) 
            or (subq_0.c3 is not NULL)) 
          and (EXISTS (
            select  
                ref_9.ttt as c0, 
                subq_0.c2 as c1, 
                ref_9.ttt as c2, 
                subq_0.c2 as c3
              from 
                students3 as ref_9
                  left join students3 as ref_10
                  on (ref_9.ttt %
-- 1920083750
 ref_9.student_id4)
              where subq_0.c1 !=
-- 962672025
 ref_10.ttt)))) 
      or (((((subq_0.c0 AND
-- 1024583019
 subq_0.c0) 
              and (subq_0.c0 /
-- 841548634
 subq_0.c0)) 
            and ((1=1))) 
          and ((1=1))) 
        and (subq_0.c3 is not NULL))) 
    or (subq_0.c0 AND
-- 932074308
 subq_0.c1))
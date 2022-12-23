select  
  nullif(case when null <>
-- 1967681095
 ref_5.xxxxxxxx then subq_1.c0 else subq_1.c0 end
      ,
    (select student_id from students)
      ) as c0, 
  subq_2.c0 as c1, 
  ref_7.student_id as c2
from 
  (select  
          ref_0.xxxxxxxx as c0
        from 
          students3 as ref_0
        where ref_0.student_id4 <=
-- 552473416
 ref_0.ttt) as subq_0
    inner join students as ref_1
          left join students as ref_2
              right join students as ref_3
              on (EXISTS (
                  select  
                      ref_3.student_id as c0, 
                      ref_2.student_id3 as c1, 
                      ref_2.student_id2 as c2, 
                      ref_3.student_id2 as c3, 
                      ref_4.student_id as c4
                    from 
                      students as ref_4
                    where (1=1)))
            right join students3 as ref_5
              inner join students as ref_6
                inner join students as ref_7
                on ((select xxxxxxxx from students3)
                       <=
-- 711845894
 null)
              on ((1<>1))
            on ((ref_5.xxxxxxxx /
-- 1782436840
 (select student_id from students)
                    ) 
                and ((1=1)))
          on ((ref_6.student_id2 ||
-- 107734713
 ref_5.ttt) 
              and ((1=1)))
        inner join (select  
              ref_8.student_id4 as c0, 
              ref_8.xxxxxxxx as c1
            from 
              students3 as ref_8
            where (1<>1)) as subq_1
        on (ref_3.student_id = subq_1.c0 )
      left join (select  
            ref_11.student_id2 as c0
          from 
            students as ref_9
                right join students as ref_10
                on (((ref_10.student_id is not NULL) 
                      and ((select ttt from students3)
                           =
-- 774044599
 99)) 
                    and (ref_10.student_id2 is NULL))
              inner join students as ref_11
              on ((1<>1))
          where (null XOR
-- 471990783
 (select ttt from students3)
                ) 
            or ((select ttt from students3)
                 ||
-- 1124311574
 ref_9.student_id2)) as subq_2
      on (ref_7.student_id = subq_2.c0 )
    on (ref_1.student_id3 =
-- 1389867269
 subq_0.c0)
where SUBTIME
-- 1443491243
(
    subq_1.c1,
    VALUES
-- 1001271361
(
      ref_5.ttt)) *
-- 1760243555
 INTERVAL
-- 104221117
(
    ref_5.ttt,
    nullif(case when ref_6.student_id >
-- 1548348142
 subq_0.c0 then (select student_id4 from students3)
           else (select student_id4 from students3)
           end
        ,
      4))
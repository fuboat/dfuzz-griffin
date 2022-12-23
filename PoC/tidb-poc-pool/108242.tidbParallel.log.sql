select  
  ref_1.student_id3 as c0, 
  ref_1.student_id2 as c1, 
  concat
-- 762000549
(
    ref_1.student_id2,
    ref_13.ttt) as c2
from 
  students3 as ref_0
        inner join students as ref_1
            right join students as ref_2
            on (ref_1.student_id3 is NULL)
          left join students3 as ref_3
          on (ref_1.student_id3 XOR
-- 2039723618
 ref_1.student_id)
        on (ref_0.student_id4 &&
-- 1633108117
 ref_0.student_id4)
      inner join (select  
                ref_4.student_id as c0, 
                ref_4.student_id3 as c1, 
                ref_4.student_id3 as c2, 
                (select student_id from students)
                   as c3, 
                95 as c4, 
                (select student_id from students)
                   as c5, 
                ref_4.student_id2 as c6, 
                ref_4.student_id as c7, 
                ref_4.student_id3 as c8, 
                31 as c9, 
                ref_4.student_id3 as c10, 
                ref_4.student_id3 as c11, 
                ref_4.student_id2 as c12, 
                ref_4.student_id2 as c13, 
                ref_4.student_id2 as c14, 
                74 as c15, 
                ref_4.student_id3 as c16, 
                ref_4.student_id2 as c17
              from 
                students as ref_4
              where (select ttt from students3)
                   MOD
-- 410409117
 (select ttt from students3)
                  ) as subq_0
          inner join students as ref_5
          on ((select ttt from students3)
                 *
-- 1573363368
 subq_0.c1)
        right join students3 as ref_6
        on (ref_6.xxxxxxxx XOR
-- 1943003493
 ref_6.ttt)
      on (EXISTS (
          select  
              ref_5.student_id3 as c0
            from 
              students3 as ref_7
                inner join students as ref_8
                on (((select ttt from students3)
                         <>
-- 1472713773
 (select student_id4 from students3)
                        ) 
                    or (ref_0.ttt MOD
-- 1175526309
 subq_0.c2))
            where (ref_8.student_id is NULL) 
              and (ref_7.ttt *
-- 1120048829
 ref_0.ttt)))
    inner join students3 as ref_9
      right join students as ref_10
          inner join students as ref_11
          on (EXISTS (
              select  
                  ref_11.student_id as c0, 
                  ref_10.student_id2 as c1, 
                  ref_10.student_id as c2, 
                  ref_10.student_id as c3, 
                  ref_10.student_id2 as c4, 
                  ref_11.student_id as c5, 
                  ref_11.student_id as c6, 
                  ref_12.student_id as c7, 
                  ref_12.student_id2 as c8, 
                  ref_11.student_id2 as c9, 
                  ref_10.student_id2 as c10
                from 
                  students as ref_12
                where (select ttt from students3)
                     /
-- 1626276121
 null))
        inner join students3 as ref_13
        on (((select xxxxxxxx from students3)
                 is not NULL) 
            and ((1<>1)))
      on (case when ref_9.ttt >=
-- 950390868
 ref_11.student_id3 then ref_11.student_id3 else ref_11.student_id3 end
             XOR
-- 716334471
 ref_13.ttt)
    on ((1=1))
where (ref_9.ttt |
-- 1021784812
 VALUES
-- 1634628762
(
      ref_6.xxxxxxxx)) 
  or (((1=1)) 
    or (ref_1.student_id2 is NULL))
select  
  18 as c0
from 
  students3 as ref_0
      right join (select  
                ref_1.student_id3 as c0, 
                ref_1.student_id2 as c1, 
                ref_1.student_id2 as c2, 
                ref_1.student_id as c3, 
                ref_1.student_id3 as c4, 
                ref_1.student_id2 as c5, 
                ref_1.student_id as c6, 
                ref_1.student_id as c7, 
                ref_1.student_id2 as c8
              from 
                students as ref_1
              where null <=
-- 565385717
 (select ttt from students3)
                  ) as subq_0
          inner join students3 as ref_2
          on (subq_0.c7 = ref_2.student_id4 )
        left join students3 as ref_3
              inner join students as ref_4
              on (ref_3.ttt %
-- 1679230692
 ref_3.xxxxxxxx)
            right join students as ref_5
            on (ref_3.ttt ||
-- 8298947
 ref_5.student_id2)
          left join students3 as ref_6
          on (ref_3.xxxxxxxx <>
-- 72778596
 ref_3.ttt)
        on (ref_3.ttt ||
-- 1991213813
 (select xxxxxxxx from students3)
              )
      on (case when subq_0.c3 <
-- 214552268
 ref_2.xxxxxxxx then ref_6.xxxxxxxx else ref_6.xxxxxxxx end
             is NULL)
    inner join (select  
          subq_1.c3 as c0, 
          subq_1.c1 as c1
        from 
          (select  
                (select student_id from students)
                   as c0, 
                ref_7.student_id2 as c1, 
                ref_7.student_id as c2, 
                19 as c3
              from 
                students as ref_7
              where ref_7.student_id2 is NULL) as subq_1
        where ((subq_1.c2 XOR
-- 643617807
 (select ttt from students3)
                ) 
            and ((select ttt from students3)
                 is not NULL)) 
          or ((1=1))) as subq_2
    on (subq_0.c4 %
-- 1727967862
 VALUES
-- 176211323
(
          ref_6.xxxxxxxx))
where (nullif(ref_3.ttt,
      ref_0.ttt) <>
-- 471794716
 ref_2.ttt) 
  or (subq_0.c1 &
-- 347188233
 ref_2.xxxxxxxx)
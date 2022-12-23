select  
  ref_4.student_id as c0, 
  subq_1.c0 as c1, 
  subq_0.c12 as c2, 
  ref_0.student_id4 as c3, 
  case when subq_0.c4 OR
-- 1051858969
 subq_0.c13 then subq_0.c13 else subq_0.c13 end
     as c4
from 
  students3 as ref_0
        right join (select  
              ref_1.student_id4 as c0, 
              ref_2.student_id4 as c1, 
              ref_3.student_id3 as c2, 
              ref_2.xxxxxxxx as c3, 
              ref_1.student_id4 as c4, 
              (select student_id3 from students)
                 as c5, 
              ref_2.student_id4 as c6, 
              ref_1.student_id4 as c7, 
              ref_3.student_id as c8, 
              59 as c9, 
              ref_1.xxxxxxxx as c10, 
              ref_2.student_id4 as c11, 
              ref_1.xxxxxxxx as c12, 
              ref_1.ttt as c13, 
              ref_2.ttt as c14, 
              ref_1.student_id4 as c15
            from 
              students3 as ref_1
                  inner join students3 as ref_2
                  on ((1=1))
                right join students as ref_3
                on (ref_3.student_id2 is not NULL)
            where ref_2.ttt ||
-- 1124311574
 ref_3.student_id2) as subq_0
        on ((select ttt from students3)
               MOD
-- 1586903190
 subq_0.c7)
      inner join students as ref_4
      on ((1=1))
    inner join (select  
          ref_6.ttt as c0
        from 
          students as ref_5
                right join students3 as ref_6
                on ((1<>1))
              left join students3 as ref_7
              on (((ref_5.student_id =
-- 780821396
 ref_7.xxxxxxxx) 
                    or (ref_6.student_id4 >=
-- 150517567
 ref_6.xxxxxxxx)) 
                  and (EXISTS (
                    select  
                        ref_7.ttt as c0, 
                        ref_8.ttt as c1, 
                        ref_6.ttt as c2
                      from 
                        students3 as ref_8
                      where ref_8.xxxxxxxx &&
-- 269455306
 ref_8.student_id4)))
            inner join students3 as ref_9
            on (ref_5.student_id3 = ref_9.student_id4 )
        where ref_5.student_id2 XOR
-- 1001089438
 ref_5.student_id3) as subq_1
    on (ref_0.student_id4 is NULL)
where case when (select student_id from students)
         %
-- 412776091
 VALUES
-- 883401305
(
        subq_0.c2) then subq_0.c1 else subq_0.c1 end
     !=
-- 35005211
 subq_0.c3
select  
  subq_1.c0 as c0, 
  nullif(subq_2.c1,
    subq_0.c1) as c1, 
  ref_9.student_id3 as c2, 
  ref_11.student_id2 as c3, 
  ref_8.student_id4 as c4, 
  subq_0.c0 as c5, 
  ref_10.student_id2 as c6, 
  subq_0.c5 as c7, 
  ref_9.student_id3 as c8, 
  ref_11.student_id3 as c9, 
  subq_0.c0 as c10, 
  subq_2.c6 as c11
from 
  (select  
                ref_0.student_id4 as c0, 
                ref_0.xxxxxxxx as c1, 
                ref_0.xxxxxxxx as c2, 
                ref_0.xxxxxxxx as c3, 
                ref_0.xxxxxxxx as c4, 
                ref_0.xxxxxxxx as c5, 
                ref_0.student_id4 as c6, 
                ref_0.student_id4 as c7, 
                ref_0.ttt as c8, 
                ref_0.ttt as c9, 
                ref_0.student_id4 as c10
              from 
                students3 as ref_0
              where (1<>1)) as subq_0
          right join students3 as ref_1
          on (ref_1.ttt is not NULL)
        inner join (select  
              ref_2.student_id2 as c0
            from 
              students as ref_2
            where (select xxxxxxxx from students3)
                 ^
-- 394622285
 ref_2.student_id2) as subq_1
        on (((1=1)) 
            or (EXISTS (
              select  
                  ref_3.student_id3 as c0, 
                  subq_0.c3 as c1, 
                  ref_1.student_id4 as c2, 
                  subq_1.c0 as c3, 
                  ref_3.student_id3 as c4, 
                  subq_1.c0 as c5, 
                  ref_1.ttt as c6, 
                  ref_3.student_id3 as c7, 
                  subq_1.c0 as c8, 
                  ref_3.student_id2 as c9, 
                  subq_1.c0 as c10, 
                  subq_1.c0 as c11, 
                  ref_1.student_id4 as c12, 
                  ref_3.student_id2 as c13, 
                  ref_3.student_id3 as c14
                from 
                  students as ref_3
                where (1=1))))
      right join (select  
            ref_4.student_id4 as c0, 
            ref_4.xxxxxxxx as c1, 
            ref_4.student_id4 as c2, 
            ref_4.xxxxxxxx as c3, 
            ref_4.xxxxxxxx as c4, 
            (select ttt from students3)
               as c5, 
            ref_4.ttt as c6
          from 
            students3 as ref_4
          where ref_4.student_id4 is not NULL) as subq_2
      on (ref_1.xxxxxxxx /
-- 1495560961
 subq_0.c6)
    inner join students3 as ref_5
          right join students3 as ref_6
            left join students3 as ref_7
            on (ref_7.student_id4 is not NULL)
          on (ref_5.xxxxxxxx = ref_7.xxxxxxxx )
        right join students3 as ref_8
            inner join students as ref_9
            on (ref_8.xxxxxxxx ||
-- 1061723147
 1)
          left join students as ref_10
          on ((select xxxxxxxx from students3)
                 ^
-- 394622285
 ref_10.student_id2)
        on (ref_7.student_id4 = ref_10.student_id )
      inner join students as ref_11
      on (ref_10.student_id2 = ref_11.student_id )
    on (((1<>1)) 
        or (case when ref_1.ttt %
-- 1848239428
 ref_1.student_id4 then ref_6.ttt else ref_6.ttt end
             %
-- 1848239428
 ref_9.student_id2))
where ref_7.xxxxxxxx ^
-- 394622285
 coalesce(VALUES
-- 521009024
(
      subq_0.c5),
    ref_7.student_id4)
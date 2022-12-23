select  
  nullif(ref_3.xxxxxxxx,
    ref_4.xxxxxxxx) as c0, 
  subq_1.c4 as c1, 
  subq_1.c2 as c2, 
  subq_1.c2 as c3
from 
  (select  
          ref_1.ttt as c0, 
          89 as c1, 
          ref_1.ttt as c2, 
          ref_1.xxxxxxxx as c3, 
          ref_1.ttt as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id2 as c6, 
          ref_1.ttt as c7, 
          84 as c8, 
          ref_1.student_id4 as c9, 
          ref_1.student_id4 as c10, 
          ref_1.ttt as c11, 
          ref_0.student_id as c12, 
          ref_0.student_id as c13, 
          ref_1.ttt as c14, 
          ref_0.student_id as c15, 
          ref_0.student_id as c16, 
          ref_1.student_id4 as c17, 
          ref_0.student_id3 as c18, 
          ref_0.student_id2 as c19, 
          ref_1.ttt as c20
        from 
          students as ref_0
            left join students3 as ref_1
            on (EXISTS (
                select  
                    ref_0.student_id2 as c0, 
                    ref_2.student_id4 as c1, 
                    ref_1.student_id4 as c2
                  from 
                    students3 as ref_2
                  where ref_2.xxxxxxxx *
-- 1972451449
 ref_2.xxxxxxxx))
        where (ref_1.xxxxxxxx >
-- 1006738678
 (select ttt from students3)
              ) 
          or (((1=1)) 
            or (ref_1.student_id4 is not NULL))) as subq_0
    right join students3 as ref_3
        inner join students3 as ref_4
        on (ref_3.ttt = ref_4.ttt )
      inner join (select  
            ref_5.student_id as c0, 
            ref_5.student_id2 as c1, 
            ref_5.student_id2 as c2, 
            ref_5.student_id as c3, 
            ref_5.student_id3 as c4
          from 
            students as ref_5
          where (select ttt from students3)
               AND
-- 1209026776
 (select ttt from students3)
              ) as subq_1
      on ((1=1))
    on (EXISTS (
        select  
            subq_1.c1 as c0, 
            ref_3.ttt as c1, 
            ref_3.ttt as c2, 
            subq_0.c2 as c3, 
            ref_4.xxxxxxxx as c4, 
            subq_1.c1 as c5, 
            ref_3.student_id4 as c6, 
            ref_3.ttt as c7
          from 
            students3 as ref_6
          where (1=1)))
where (VALUES
-- 1549678649
(
      subq_0.c14) /
-- 185402260
 subq_0.c10) 
  and (subq_0.c0 <=
-- 1538044131
 subq_0.c3)
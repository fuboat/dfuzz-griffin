select  
  ref_0.student_id as c0, 
  ref_2.student_id3 as c1, 
  ref_6.student_id3 as c2, 
  subq_1.c1 as c3, 
  case when (1<>1) then ref_0.student_id else ref_0.student_id end
     as c4, 
  61 as c5, 
  subq_1.c4 as c6
from 
  students as ref_0
    inner join (select  
            ref_1.xxxxxxxx as c0, 
            (select student_id4 from students3)
               as c1, 
            ref_1.student_id4 as c2, 
            ref_1.xxxxxxxx as c3, 
            ref_1.ttt as c4, 
            (select student_id4 from students3)
               as c5, 
            ref_1.ttt as c6, 
            ref_1.xxxxxxxx as c7, 
            54 as c8
          from 
            students3 as ref_1
          where ref_1.student_id4 is NULL) as subq_0
      right join students as ref_2
        inner join (select  
                ref_3.xxxxxxxx as c0, 
                ref_3.ttt as c1, 
                ref_3.student_id4 as c2, 
                ref_3.xxxxxxxx as c3, 
                ref_3.xxxxxxxx as c4, 
                ref_3.student_id4 as c5
              from 
                students3 as ref_3
              where EXISTS (
                select  
                    ref_3.ttt as c0, 
                    ref_4.student_id as c1, 
                    ref_4.student_id2 as c2, 
                    ref_4.student_id3 as c3, 
                    ref_4.student_id2 as c4, 
                    ref_4.student_id3 as c5, 
                    ref_4.student_id2 as c6, 
                    ref_3.student_id4 as c7, 
                    ref_4.student_id3 as c8, 
                    ref_3.ttt as c9, 
                    ref_3.ttt as c10, 
                    ref_4.student_id as c11, 
                    ref_4.student_id as c12, 
                    ref_4.student_id2 as c13, 
                    (select student_id4 from students3)
                       as c14, 
                    ref_3.xxxxxxxx as c15, 
                    ref_3.student_id4 as c16, 
                    ref_4.student_id3 as c17, 
                    ref_3.ttt as c18, 
                    (select student_id4 from students3)
                       as c19, 
                    ref_3.xxxxxxxx as c20, 
                    ref_3.ttt as c21
                  from 
                    students as ref_4
                  where (((1=1)) 
                      and (EXISTS (
                        select  
                            ref_3.student_id4 as c0, 
                            ref_5.student_id as c1, 
                            ref_5.student_id2 as c2, 
                            ref_3.student_id4 as c3, 
                            ref_4.student_id3 as c4, 
                            ref_5.student_id2 as c5
                          from 
                            students as ref_5
                          where (ref_3.xxxxxxxx >=
-- 1052011988
 (select xxxxxxxx from students3)
                                ) 
                            and (((ref_3.xxxxxxxx OR
-- 342203278
 ref_3.xxxxxxxx) 
                                and (ref_3.ttt is not NULL)) 
                              or ((1<>1)))))) 
                    and (ref_4.student_id |
-- 777053699
 ref_3.ttt))) as subq_1
          right join students as ref_6
          on (subq_1.c2 !=
-- 1272901588
 subq_1.c2)
        on ((ref_2.student_id is NULL) 
            and (subq_1.c0 is NULL))
      on ((((1=1)) 
            and (((subq_0.c4 <
-- 198892708
 subq_0.c0) 
                or (subq_1.c5 ||
-- 1498923354
 (select ttt from students3)
                    )) 
              and (subq_0.c0 is not NULL))) 
          and ((subq_0.c0 ||
-- 1747171432
 subq_0.c6) 
            and (ref_6.student_id2 is not NULL)))
    on (ref_0.student_id3 = ref_2.student_id )
where (VALUES
-- 1810518384
(
      subq_0.c7) ||
-- 845251340
 subq_1.c0) 
  or (coalesce(case when subq_0.c6 %
-- 497402795
 subq_0.c3 then subq_1.c3 else subq_1.c3 end
        ,
      null) is NULL)
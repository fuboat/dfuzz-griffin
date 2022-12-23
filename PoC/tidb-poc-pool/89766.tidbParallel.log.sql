select  
  nullif(subq_0.c0,
    (select student_id4 from students3)
      ) as c0, 
  subq_0.c3 as c1, 
  72 as c2, 
  STR_TO_DATE
-- 1987489992
(
    STR_TO_DATE
-- 2100731660
(
      nullif(subq_0.c1,
        subq_0.c2),
      subq_0.c1),
    (select ttt from students3)
      ) as c3
from 
  (select  
        ref_1.student_id2 as c0, 
        (select student_id2 from students)
           as c1, 
        ref_3.student_id3 as c2, 
        41 as c3, 
        ref_2.student_id3 as c4
      from 
        students3 as ref_0
          inner join students as ref_1
            right join students as ref_2
              right join students as ref_3
              on ((select ttt from students3)
                     *
-- 378409503
 (select ttt from students3)
                    )
            on (ref_1.student_id = ref_3.student_id )
          on (ref_0.student_id4 = ref_1.student_id )
      where ref_0.xxxxxxxx LIKE
-- 733053144
 ref_0.ttt) as subq_0
where EXISTS (
  select  
      subq_0.c1 as c0, 
      subq_1.c0 as c1, 
      ref_4.student_id as c2, 
      ref_8.student_id2 as c3, 
      ref_7.xxxxxxxx as c4, 
      94 as c5, 
      ref_8.student_id as c6
    from 
      students as ref_4
        left join (select  
                subq_0.c0 as c0
              from 
                students3 as ref_5
              where ((EXISTS (
                    select  
                        ref_5.student_id4 as c0
                      from 
                        students as ref_6
                      where (1=1))) 
                  or (subq_0.c2 is NULL)) 
                and (((1=1)) 
                  and (subq_0.c0 !=
-- 35005211
 (select xxxxxxxx from students3)
                      ))) as subq_1
          inner join students3 as ref_7
            inner join students as ref_8
            on (ref_7.ttt |
-- 606199759
 ref_7.xxxxxxxx)
          on (subq_1.c0 is NULL)
        on ((52 is not NULL) 
            or (ref_8.student_id2 is NULL))
    where VALUES
-- 1261227241
(
        ref_4.student_id) <
-- 706043324
 ref_7.ttt)
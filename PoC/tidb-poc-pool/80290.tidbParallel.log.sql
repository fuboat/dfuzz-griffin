select  
  subq_0.c2 as c0, 
  DATE
-- 356052097
(
    subq_0.c2) as c1, 
  subq_3.c0 as c2, 
  subq_1.c3 as c3, 
  ref_1.student_id as c4, 
  (select xxxxxxxx from students3)
     as c5, 
  subq_3.c0 as c6, 
  subq_0.c2 as c7, 
  ref_1.student_id3 as c8, 
  ROUND
-- 386997339
(
    subq_0.c2,
    subq_1.c3) as c9, 
  subq_2.c1 as c10, 
  ref_1.student_id as c11, 
  subq_1.c2 as c12, 
  ref_1.student_id3 as c13, 
  subq_1.c0 as c14, 
  ref_1.student_id2 as c15, 
  subq_1.c3 as c16, 
  subq_1.c0 as c17, 
  subq_0.c0 as c18, 
  (select ttt from students3)
     as c19, 
  45 as c20, 
  ref_1.student_id2 as c21, 
  (select student_id3 from students)
     as c22
from 
  (select  
          ref_0.ttt as c0, 
          case when ref_0.student_id4 OR
-- 252818718
 ref_0.xxxxxxxx then ref_0.student_id4 else ref_0.student_id4 end
             as c1, 
          ref_0.xxxxxxxx as c2
        from 
          students3 as ref_0
        where (ref_0.xxxxxxxx >=
-- 1882322541
 ref_0.ttt) 
          and (ref_0.ttt OR
-- 955982431
 ref_0.student_id4)) as subq_0
    left join students as ref_1
        inner join (select  
              ref_2.student_id3 as c0, 
              ref_3.student_id3 as c1, 
              ref_2.student_id3 as c2, 
              (select ttt from students3)
                 as c3
            from 
              students as ref_2
                inner join students as ref_3
                on (ref_3.student_id2 /
-- 1351426360
 (select xxxxxxxx from students3)
                      )
            where null !=
-- 474061759
 ref_3.student_id2) as subq_1
        on ((subq_1.c1 is not NULL) 
            or (subq_1.c0 MOD
-- 1543173172
 null))
      left join (select  
              ref_4.student_id as c0, 
              ref_4.student_id3 as c1, 
              ref_4.student_id2 as c2, 
              ref_4.student_id as c3, 
              ref_4.student_id3 as c4, 
              ref_4.student_id3 as c5, 
              ref_4.student_id3 as c6
            from 
              students as ref_4
            where (select student_id3 from students)
                 is not NULL) as subq_2
        left join (select  
              ref_5.student_id3 as c0, 
              ref_5.student_id2 as c1
            from 
              students as ref_5
            where (((select ttt from students3)
                     %
-- 2008572202
 null) 
                and (ref_5.student_id2 is not NULL)) 
              and ((select ttt from students3)
                   ^
-- 1722900352
 (select ttt from students3)
                  )) as subq_3
        on (subq_2.c6 is not NULL)
      on (CHARACTER_LENGTH
-- 959337207
(
            subq_1.c3) LIKE
-- 527271028
 subq_2.c6)
    on (((subq_1.c1 is NULL) 
          and (subq_0.c2 <
-- 2132885249
 subq_0.c2)) 
        or (subq_3.c1 %
-- 299872531
 subq_0.c0))
where VALUES
-- 1732499486
(
    subq_1.c3) OR
-- 1420169790
 subq_1.c3
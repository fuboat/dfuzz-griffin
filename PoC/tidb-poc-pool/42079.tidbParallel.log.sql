select  
  (select xxxxxxxx from students3)
     as c0, 
  (select ttt from students3)
     as c1, 
  ref_3.student_id as c2, 
  (select student_id from students)
     as c3, 
  subq_1.c2 as c4, 
  subq_1.c6 as c5, 
  ref_1.student_id4 as c6, 
  ref_4.xxxxxxxx as c7, 
  subq_0.c2 as c8, 
  subq_1.c6 as c9, 
  30 as c10, 
  2 as c11, 
  UUID_TO_BIN
-- 895747335
(
    subq_2.c1,
    (select ttt from students3)
      ) as c12, 
  case when (ref_2.xxxxxxxx *
-- 1312033081
 (select xxxxxxxx from students3)
          ) 
      or (ref_1.ttt >
-- 835787884
 subq_0.c3) then subq_0.c3 else subq_0.c3 end
     as c13, 
  ref_1.ttt as c14, 
  ref_2.xxxxxxxx as c15, 
  subq_0.c0 as c16, 
  subq_2.c1 as c17, 
  ref_4.ttt as c18
from 
  (select  
          34 as c0, 
          ref_0.ttt as c1, 
          (select student_id3 from students)
             as c2, 
          ref_0.student_id4 as c3, 
          ref_0.student_id4 as c4
        from 
          students3 as ref_0
        where (select student_id from students)
             is NULL) as subq_0
    inner join students3 as ref_1
          left join students3 as ref_2
              inner join students as ref_3
              on (ref_3.student_id2 AND
-- 1752367198
 ref_2.xxxxxxxx)
            right join students3 as ref_4
            on (ref_3.student_id XOR
-- 232970514
 ref_2.student_id4)
          on (ref_4.xxxxxxxx &&
-- 933773484
 ref_1.xxxxxxxx)
        right join (select  
              ref_5.student_id3 as c0, 
              ref_5.student_id2 as c1, 
              ref_5.student_id as c2, 
              (select student_id3 from students)
                 as c3, 
              ref_5.student_id2 as c4, 
              ref_6.xxxxxxxx as c5, 
              ref_5.student_id3 as c6, 
              (select student_id4 from students3)
                 as c7
            from 
              students as ref_5
                inner join students3 as ref_6
                on ((1=1))
            where (1 is NULL) 
              or (ref_6.ttt OR
-- 2082360401
 ref_6.ttt)) as subq_1
        on (subq_1.c1 AND
-- 752027138
 (select student_id4 from students3)
              )
      left join (select  
            ref_7.student_id4 as c0, 
            ref_7.ttt as c1, 
            ref_7.ttt as c2, 
            ref_7.ttt as c3, 
            ref_7.xxxxxxxx as c4
          from 
            students3 as ref_7
          where ((select xxxxxxxx from students3)
                 LIKE
-- 1682613748
 ref_7.xxxxxxxx) 
            or (ref_7.student_id4 LIKE
-- 1143932915
 ref_7.student_id4)) as subq_2
      on (subq_2.c3 <
-- 166784600
 subq_1.c6)
    on (((ref_1.xxxxxxxx ^
-- 1426647847
 subq_0.c1) 
          or ((select student_id from students)
               is not NULL)) 
        and (((subq_0.c1 &
-- 1939309556
 subq_0.c1) 
            and (subq_1.c7 is not NULL)) 
          or (ref_1.xxxxxxxx *
-- 1108400044
 ref_4.ttt)))
where subq_1.c7 |
-- 1210750266
 VALUES
-- 1275803427
(
    ref_2.xxxxxxxx)
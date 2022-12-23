select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  abs
-- 2143651652
(
    (select ttt from students3)
      ) as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5
from 
  (select  
        ref_3.student_id as c0
      from 
        students as ref_0
            inner join students3 as ref_1
            on (ref_1.student_id4 MOD
-- 1999701161
 ref_1.ttt)
          inner join students as ref_2
                inner join students as ref_3
                on ((select xxxxxxxx from students3)
                       MOD
-- 1519235462
 ref_2.student_id)
              right join students as ref_4
              on (EXISTS (
                  select  
                      ref_2.student_id2 as c0, 
                      ref_4.student_id2 as c1, 
                      ref_3.student_id3 as c2, 
                      ref_2.student_id as c3, 
                      ref_4.student_id3 as c4, 
                      ref_3.student_id3 as c5, 
                      ref_5.xxxxxxxx as c6, 
                      (select student_id from students)
                         as c7, 
                      ref_3.student_id3 as c8
                    from 
                      students3 as ref_5
                    where EXISTS (
                      select  
                          ref_2.student_id3 as c0, 
                          ref_3.student_id as c1, 
                          ref_3.student_id2 as c2, 
                          25 as c3, 
                          ref_5.xxxxxxxx as c4, 
                          (select xxxxxxxx from students3)
                             as c5, 
                          ref_4.student_id3 as c6, 
                          ref_2.student_id2 as c7, 
                          ref_5.ttt as c8, 
                          ref_3.student_id3 as c9, 
                          ref_2.student_id as c10, 
                          ref_4.student_id2 as c11, 
                          ref_2.student_id2 as c12, 
                          ref_3.student_id as c13, 
                          27 as c14, 
                          ref_6.ttt as c15, 
                          ref_2.student_id as c16
                        from 
                          students3 as ref_6
                        where ref_4.student_id is not NULL)))
            inner join students3 as ref_7
            on (ref_7.xxxxxxxx OR
-- 2111866225
 ref_7.ttt)
          on ((1=1))
      where ref_7.xxxxxxxx =
-- 1406067367
 ref_7.xxxxxxxx) as subq_0
where case when nullif(null,
        (select xxxxxxxx from students3)
          ) MOD
-- 1519235462
 subq_0.c0 then null else null end
     ^
-- 287581221
 nullif(VALUES
-- 664078259
(
      subq_0.c0),
    case when case when (1<>1) then JSON_OBJECT
-- 606872162
(
            subq_0.c0,
            null) else JSON_OBJECT
-- 606872162
(
            subq_0.c0,
            null) end
           AND
-- 1412609598
 CONCAT
-- 437765757
(
          null) then case when (82 is NULL) 
          and (subq_0.c0 is NULL) then ceiling
-- 625798426
(
          subq_0.c0) else ceiling
-- 625798426
(
          subq_0.c0) end
         else case when (82 is NULL) 
          and (subq_0.c0 is NULL) then ceiling
-- 625798426
(
          subq_0.c0) else ceiling
-- 625798426
(
          subq_0.c0) end
         end
      )
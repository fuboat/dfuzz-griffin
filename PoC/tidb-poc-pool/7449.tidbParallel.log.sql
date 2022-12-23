WITH 
jennifer_0 AS (select  
    subq_1.c0 as c0, 
    (select xxxxxxxx from students3)
       as c1, 
    (select student_id4 from students3)
       as c2
  from 
    (select  
            ref_0.student_id2 as c0, 
            ref_0.student_id as c1, 
            78 as c2, 
            ref_0.student_id as c3, 
            ref_0.student_id3 as c4
          from 
            students as ref_0
          where (select ttt from students3)
               &
-- 760313750
 null) as subq_0
      right join (select  
            ref_1.student_id as c0
          from 
            students as ref_1
          where ref_1.student_id3 is NULL) as subq_1
      on (subq_0.c4 = subq_1.c0 )
  where subq_0.c4 !=
-- 1967513926
 subq_0.c1)
select  
    subq_2.c0 as c0
  from 
    (select  
            ref_2.student_id3 as c0, 
            ref_2.student_id3 as c1, 
            ref_2.student_id2 as c2, 
            ref_2.student_id as c3, 
            ref_2.student_id as c4, 
            ref_2.student_id2 as c5, 
            ref_2.student_id as c6, 
            ref_2.student_id3 as c7, 
            (select ttt from students3)
               as c8, 
            (select student_id3 from students)
               as c9, 
            ref_2.student_id as c10, 
            ref_2.student_id3 as c11, 
            ref_2.student_id as c12, 
            ref_2.student_id2 as c13, 
            ref_2.student_id as c14
          from 
            students as ref_2
          where (select ttt from students3)
               !=
-- 1804289383
 null) as subq_2
      right join (select  
            ref_3.student_id as c0, 
            ref_3.student_id2 as c1, 
            ref_3.student_id as c2, 
            ref_3.student_id2 as c3, 
            ref_3.student_id2 as c4, 
            ref_3.student_id as c5, 
            ref_3.student_id2 as c6, 
            ref_3.student_id2 as c7, 
            ref_3.student_id2 as c8
          from 
            students as ref_3
          where (EXISTS (
              select  
                  ref_4.ttt as c0, 
                  ref_3.student_id3 as c1, 
                  ref_4.xxxxxxxx as c2, 
                  ref_3.student_id2 as c3, 
                  ref_3.student_id3 as c4, 
                  ref_4.xxxxxxxx as c5, 
                  ref_3.student_id as c6, 
                  ref_3.student_id2 as c7, 
                  ref_4.ttt as c8, 
                  ref_4.xxxxxxxx as c9, 
                  ref_3.student_id2 as c10
                from 
                  students3 as ref_4
                where (((1<>1)) 
                    or (ref_3.student_id2 is NULL)) 
                  and (ref_4.ttt is not NULL))) 
            or (((ref_3.student_id &&
-- 1947346619
 null) 
                or (EXISTS (
                  select  
                      ref_5.ttt as c0, 
                      ref_3.student_id3 as c1, 
                      ref_5.student_id4 as c2, 
                      ref_3.student_id2 as c3, 
                      ref_5.xxxxxxxx as c4, 
                      ref_5.xxxxxxxx as c5
                    from 
                      students3 as ref_5
                    where ref_5.ttt XOR
-- 993967637
 ref_5.xxxxxxxx))) 
              and (null <=
-- 396473730
 ref_3.student_id2))) as subq_3
      on ((1<>1))
  where ATAN
-- 1287726651
(
      VALUES
-- 1261227241
(
        subq_2.c6)) %
-- 135497281
 subq_2.c8

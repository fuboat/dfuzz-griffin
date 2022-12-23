WITH 
jennifer_0 AS (select  
    subq_1.c11 as c0, 
    ref_3.student_id as c1, 
    ref_3.student_id2 as c2, 
    subq_0.c0 as c3, 
    subq_1.c4 as c4, 
    ref_3.student_id3 as c5, 
    ref_5.student_id4 as c6, 
    ref_5.xxxxxxxx as c7, 
    subq_0.c6 as c8, 
    84 as c9
  from 
    (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id3 as c2, 
            ref_0.student_id3 as c3, 
            ref_0.student_id as c4, 
            (select student_id4 from students3)
               as c5, 
            ref_0.student_id2 as c6
          from 
            students as ref_0
          where (ref_0.student_id >=
-- 1350490027
 ref_0.student_id) 
            or (((select xxxxxxxx from students3)
                   LIKE
-- 1967513926
 (select xxxxxxxx from students3)
                  ) 
              or (ref_0.student_id3 =
-- 596516649
 ref_0.student_id2))) as subq_0
      inner join students3 as ref_1
            left join students as ref_2
              inner join students as ref_3
              on (ref_3.student_id2 LIKE
-- 1102520059
 (select xxxxxxxx from students3)
                    )
            on (ref_1.student_id4 = ref_2.student_id )
          left join students3 as ref_4
          on (ref_3.student_id2 = ref_4.student_id4 )
        inner join students3 as ref_5
          left join (select  
                ref_6.student_id3 as c0, 
                ref_6.student_id3 as c1, 
                ref_6.student_id3 as c2, 
                ref_6.student_id as c3, 
                ref_6.student_id2 as c4, 
                ref_6.student_id3 as c5, 
                ref_6.student_id2 as c6, 
                ref_6.student_id3 as c7, 
                ref_6.student_id2 as c8, 
                ref_6.student_id3 as c9, 
                ref_6.student_id3 as c10, 
                ref_6.student_id as c11
              from 
                students as ref_6
              where (ref_6.student_id2 >=
-- 1350490027
 ref_6.student_id3) 
                or ((((select xxxxxxxx from students3)
                         LIKE
-- 1967513926
 cast(null as TEXT)) 
                    or (ref_6.student_id3 is not NULL)) 
                  or ((select xxxxxxxx from students3)
                       LIKE
-- 2044897763
 ref_6.student_id))) as subq_1
          on ((select student_id from students)
                 >
-- 1025202362
 subq_1.c0)
        on ((1=1))
      on (subq_0.c0 = ref_5.student_id4 )
  where subq_1.c11 =
-- 596516649
 ref_2.student_id), 

jennifer_1 AS (select  
    ref_7.student_id2 as c0
  from 
    students as ref_7
  where ref_7.student_id3 <=
-- 719885386
 ref_7.student_id)
select  
    54 as c0, 
    ref_9.student_id4 as c1, 
    ref_9.student_id4 as c2, 
    ref_9.xxxxxxxx as c3, 
    ref_10.xxxxxxxx as c4
  from 
    students as ref_8
        right join students3 as ref_9
        on (ref_9.student_id4 !=
-- 1804289383
 ref_8.student_id2)
      inner join students3 as ref_10
      on (ref_10.student_id4 is NULL)
  where ((1=1)) 
    or (((1=1)) 
      and (ref_10.xxxxxxxx LIKE
-- 1967513926
 REGEXP_REPLACE
-- 570073850
(
          cast(cast(null as TEXT) as TEXT),
          cast(ref_9.xxxxxxxx as TEXT))))

WITH 
jennifer_0 AS (select  
    ref_0.student_id4 as c0, 
    ref_0.xxxxxxxx as c1, 
    ref_0.xxxxxxxx as c2, 
    ref_0.student_id4 as c3
  from 
    students3 as ref_0
  where (select ttt from students3)
       OR
-- 1430304607
 ref_0.ttt), 

jennifer_1 AS (select  
    ref_2.student_id3 as c0, 
    (select ttt from students3)
       as c1, 
    (select ttt from students3)
       as c2, 
    YEARWEEK
-- 1356676291
(
      ref_1.student_id,
      subq_0.c2) as c3, 
    ref_1.student_id3 as c4
  from 
    students as ref_1
        inner join students as ref_2
        on (null &&
-- 1469669516
 ref_1.student_id2)
      right join (select  
            ref_3.student_id3 as c0, 
            ref_3.student_id2 as c1, 
            ref_4.student_id4 as c2
          from 
            students as ref_3
                inner join students3 as ref_4
                on (ref_4.ttt &
-- 140921664
 ref_4.xxxxxxxx)
              right join students3 as ref_5
              on (ref_4.student_id4 = ref_5.student_id4 )
          where (ref_4.xxxxxxxx &
-- 200600487
 ref_5.ttt) 
            and ((1<>1))) as subq_0
      on (ref_2.student_id2 = subq_0.c0 )
  where FORMAT_BYTES
-- 633194850
(
      case when subq_0.c2 &
-- 414930983
 null then VALUES
-- 2084261667
(
          ref_2.student_id2) else VALUES
-- 2084261667
(
          ref_2.student_id2) end
        ) *
-- 601396580
 ref_1.student_id2)
select  
    subq_1.c0 as c0
  from 
    (select  
          ref_8.xxxxxxxx as c0
        from 
          jennifer_0 as ref_6
              inner join students3 as ref_7
              on (ref_6.c0 = ref_7.student_id4 )
            right join students3 as ref_8
            on (ref_7.ttt ^
-- 638610391
 ref_7.student_id4)
        where (ref_8.ttt is not NULL) 
          and (ref_8.ttt =
-- 2020909913
 83)) as subq_1
  where case when case when subq_1.c0 &&
-- 180728634
 98 then case when EXISTS (
              select  
                  95 as c0, 
                  ref_9.c4 as c1, 
                  (select student_id4 from students3)
                     as c2, 
                  ref_9.c0 as c3, 
                  ref_9.c1 as c4, 
                  subq_1.c0 as c5, 
                  ref_9.c2 as c6, 
                  subq_1.c0 as c7, 
                  6 as c8, 
                  subq_1.c0 as c9
                from 
                  jennifer_1 as ref_9
                where (1=1)) then (select student_id from students)
               else (select student_id from students)
               end
             else case when EXISTS (
              select  
                  95 as c0, 
                  ref_9.c4 as c1, 
                  (select student_id4 from students3)
                     as c2, 
                  ref_9.c0 as c3, 
                  ref_9.c1 as c4, 
                  subq_1.c0 as c5, 
                  ref_9.c2 as c6, 
                  subq_1.c0 as c7, 
                  6 as c8, 
                  subq_1.c0 as c9
                from 
                  jennifer_1 as ref_9
                where (1=1)) then (select student_id from students)
               else (select student_id from students)
               end
             end
           ||
-- 973130968
 DAY
-- 925754977
(
          bit_length
-- 278933610
(
            subq_1.c0)) then null else null end
       LIKE
-- 461669460
 subq_1.c0

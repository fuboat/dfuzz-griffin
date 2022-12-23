WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c5 as c1
  from 
    (select  
          (select student_id2 from students)
             as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id3 as c6, 
          ref_0.student_id as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id2 as c9, 
          ref_0.student_id as c10, 
          ref_0.student_id2 as c11
        from 
          students as ref_0
        where (select ttt from students3)
             *
-- 1205695480
 null) as subq_0
  where ((select xxxxxxxx from students3)
         <=
-- 129900479
 case when EXISTS (
          select  
              ref_1.student_id3 as c0, 
              ref_1.student_id3 as c1, 
              subq_0.c4 as c2, 
              subq_0.c7 as c3, 
              ref_1.student_id2 as c4, 
              subq_0.c10 as c5, 
              ref_1.student_id3 as c6
            from 
              students as ref_1
            where subq_0.c0 ^
-- 2038453666
 (select ttt from students3)
                ) then null else null end
        ) 
    and (case when subq_0.c3 is NULL then case when subq_0.c2 is not NULL then null else null end
           else case when subq_0.c2 is not NULL then null else null end
           end
         ||
-- 419511818
 (select xxxxxxxx from students3)
        )), 

jennifer_1 AS (select  
    (select student_id2 from students)
       as c0, 
    JSON_REMOVE
-- 390330255
(
      ref_2.ttt,
      ref_2.student_id4) as c1, 
    ref_2.ttt as c2, 
    ref_2.student_id4 as c3, 
    ref_2.student_id4 as c4, 
    ref_2.ttt as c5, 
    ref_2.xxxxxxxx as c6, 
    ref_2.ttt as c7, 
    ref_2.xxxxxxxx as c8, 
    ref_2.xxxxxxxx as c9, 
    ref_2.student_id4 as c10, 
    ref_2.xxxxxxxx as c11, 
    33 as c12, 
    case when ref_2.xxxxxxxx ^
-- 324295909
 ref_2.ttt then case when ref_2.xxxxxxxx AND
-- 935390716
 ref_2.ttt then (select student_id from students)
           else (select student_id from students)
           end
         else case when ref_2.xxxxxxxx AND
-- 935390716
 ref_2.ttt then (select student_id from students)
           else (select student_id from students)
           end
         end
       as c13, 
    ref_2.xxxxxxxx as c14, 
    ref_2.student_id4 as c15, 
    ref_2.ttt as c16, 
    ref_2.ttt as c17, 
    case when ref_2.student_id4 <>
-- 455780329
 ref_2.ttt then ref_2.student_id4 else ref_2.student_id4 end
       as c18, 
    ref_2.student_id4 as c19, 
    ref_2.student_id4 as c20
  from 
    students3 as ref_2
  where ref_2.student_id4 &&
-- 1367426141
 case when ref_2.xxxxxxxx %
-- 1596390851
 ref_2.ttt then ref_2.ttt else ref_2.ttt end
      )
select  
    subq_1.c9 as c0, 
    subq_1.c3 as c1, 
    STR_TO_DATE
-- 1894395019
(
      null,
      subq_1.c5) as c2, 
    subq_1.c0 as c3, 
    subq_1.c1 as c4, 
    case when (1=1) then subq_1.c7 else subq_1.c7 end
       as c5
  from 
    (select  
          ref_3.ttt as c0, 
          ref_5.c0 as c1, 
          ref_3.ttt as c2, 
          ref_5.c1 as c3, 
          ref_5.c1 as c4, 
          ref_4.student_id as c5, 
          ref_5.c1 as c6, 
          ref_4.student_id3 as c7, 
          ref_5.c0 as c8, 
          ref_3.xxxxxxxx as c9, 
          ref_4.student_id3 as c10
        from 
          students3 as ref_3
              inner join students as ref_4
              on (ref_3.xxxxxxxx is NULL)
            left join jennifer_0 as ref_5
            on (ref_4.student_id2 is NULL)
        where (ref_4.student_id3 OR
-- 1053479870
 ref_3.ttt) 
          or (((ref_3.ttt !=
-- 960657146
 ref_4.student_id3) 
              and (ref_5.c1 is not NULL)) 
            or (ref_4.student_id2 %
-- 1191428862
 ref_5.c1))) as subq_1
  where (subq_1.c8 AND
-- 1178328378
 subq_1.c9) 
    or (null <>
-- 1349933399
 VALUES
-- 507139204
(
        subq_1.c9))

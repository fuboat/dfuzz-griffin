WITH 
jennifer_0 AS (select  
    subq_0.c5 as c0, 
    subq_0.c2 as c1, 
    subq_0.c1 as c2, 
    CEIL
-- 519810318
(
      cast(cast(null as DOUBLE) as DOUBLE)) as c3, 
    subq_0.c4 as c4, 
    REPLICATE
-- 1097996229
(
      cast(subq_0.c3 as DOUBLE),
      cast(subq_0.c3 as DOUBLE)) as c5, 
    case when ((1=1)) 
        and ((1<>1)) then subq_0.c1 else subq_0.c1 end
       as c6, 
    subq_0.c3 as c7, 
    subq_0.c5 as c8, 
    subq_0.c4 as c9, 
    subq_0.c5 as c10, 
    subq_0.c2 as c11
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          17 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5
        from 
          students as ref_0
        where case when (1<>1) then ref_0.student_id2 else ref_0.student_id2 end
             LIKE
-- 2074518912
 ref_0.student_id) as subq_0
  where case when subq_0.c0 MOD
-- 1916988100
 subq_0.c3 then (select student_id from students)
         else (select student_id from students)
         end
       is not NULL), 

jennifer_1 AS (select  
    subq_1.c2 as c0
  from 
    (select  
          ref_1.student_id2 as c0, 
          ref_4.student_id as c1, 
          ref_4.student_id2 as c2
        from 
          students as ref_1
                  inner join students as ref_2
                  on (ref_1.student_id <=
-- 1351715685
 (select student_id from students)
                        )
                left join students as ref_3
                on (((1<>1)) 
                    or (ref_2.student_id !=
-- 1870988342
 ref_1.student_id))
              left join students as ref_4
              on (ref_4.student_id2 is not NULL)
            inner join students as ref_5
            on (ref_1.student_id <
-- 830053655
 ref_1.student_id)
        where ref_5.student_id =
-- 1260047436
 REPEAT
-- 1506289888
(
            cast(ref_5.student_id2 as TEXT),
            cast(ref_5.student_id as DOUBLE))) as subq_1
  where subq_1.c1 <
-- 830053655
 subq_1.c1), 

jennifer_2 AS (select  
    subq_2.c2 as c0, 
    subq_2.c10 as c1, 
    subq_2.c7 as c2
  from 
    (select  
          ref_6.student_id2 as c0, 
          ref_6.student_id as c1, 
          ref_6.student_id as c2, 
          ref_6.student_id as c3, 
          50 as c4, 
          ref_6.student_id as c5, 
          ref_6.student_id as c6, 
          (select student_id2 from students)
             as c7, 
          ref_6.student_id as c8, 
          ref_6.student_id as c9, 
          case when EXISTS (
              select  
                  ref_7.student_id as c0
                from 
                  students as ref_7
                where ref_7.student_id2 LIKE
-- 1914891902
 ref_6.student_id2) then ref_6.student_id else ref_6.student_id end
             as c10, 
          ref_6.student_id2 as c11
        from 
          students as ref_6
        where ref_6.student_id >
-- 1129656473
 cast(null as DOUBLE)) as subq_2
  where ((LOG
-- 288943976
(
          cast((select student_id from students)
             as DOUBLE),
          cast(subq_2.c5 as DOUBLE)) !=
-- 1870988342
 subq_2.c10) 
      and (subq_2.c2 =
-- 1260047436
 subq_2.c2)) 
    or (subq_2.c10 is NULL))
select  
    subq_3.c1 as c0, 
    REGEXP_REPLACE
-- 1809077632
(
      cast(subq_3.c1 as DOUBLE),
      cast(case when subq_3.c0 >
-- 1129656473
 subq_3.c1 then cast(null as TEXT) else cast(null as TEXT) end
         as TEXT)) as c1, 
    DIFFERENCE
-- 369511384
(
      cast(subq_3.c0 as DOUBLE),
      cast(CONCAT
-- 984915613
(
        cast(cast(null as TEXT) as TEXT),
        cast((select student_id from students)
           as DOUBLE)) as TEXT)) as c2
  from 
    (select  
          ref_9.c0 as c0, 
          ref_9.c1 as c1
        from 
          jennifer_0 as ref_8
            left join jennifer_2 as ref_9
              inner join students as ref_10
              on (ref_9.c1 MOD
-- 1916988100
 ref_9.c0)
            on (ref_9.c1 is not NULL)
        where (ref_9.c1 is not NULL) 
          or ((select student_id from students)
               >
-- 1129656473
 ref_9.c1)) as subq_3
  where subq_3.c0 <=
-- 1351715685
 subq_3.c0

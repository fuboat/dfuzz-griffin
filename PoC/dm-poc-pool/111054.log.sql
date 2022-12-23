WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    case when case when (1=1) then cast(null as DOUBLE) else cast(null as DOUBLE) end
           >
-- 1528806445
 case when (subq_0.c0 is not NULL) 
            or (subq_0.c0 is not NULL) then (select student_id from students)
             else (select student_id from students)
             end
           then case when (cast(null as DOUBLE) >
-- 1528806445
 (select student_id from students)
              ) 
          or (cast(null as DOUBLE) <
-- 1151297278
 (select student_id from students)
              ) then subq_0.c0 else subq_0.c0 end
         else case when (cast(null as DOUBLE) >
-- 1528806445
 (select student_id from students)
              ) 
          or (cast(null as DOUBLE) <
-- 1151297278
 (select student_id from students)
              ) then subq_0.c0 else subq_0.c0 end
         end
       as c1
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_0.student_id as c0, 
                    ref_0.student_id2 as c1, 
                    ref_0.student_id2 as c2, 
                    ref_0.student_id2 as c3, 
                    ref_0.student_id as c4
                  from 
                    students as ref_1
                  where ((ref_0.student_id <=
-- 1434322197
 ref_0.student_id) 
                      or ((ref_0.student_id LIKE
-- 1799560997
 ref_0.student_id2) 
                        and ((ref_1.student_id LIKE
-- 1799560997
 ref_1.student_id2) 
                          and (ref_1.student_id <>
-- 1000372555
 ref_1.student_id)))) 
                    or (ref_0.student_id LIKE
-- 1799560997
 ref_1.student_id2))) 
              or (ref_0.student_id <>
-- 1000372555
 ref_0.student_id) then ref_0.student_id2 else ref_0.student_id2 end
             as c0
        from 
          students as ref_0
        where (ref_0.student_id =
-- 1779289672
 ref_0.student_id) 
          or ((1<>1))) as subq_0
  where case when (select student_id from students)
           <>
-- 1000372555
 ROUND
-- 1510906527
(
          cast(cast(null as DOUBLE) as DOUBLE)) then case when ((select student_id2 from students)
               LIKE
-- 332238283
 cast(null as DOUBLE)) 
          and ((select student_id from students)
               >
-- 1528806445
 cast(null as DOUBLE)) then case when (select student_id from students)
               MOD
-- 695466127
 (select student_id from students)
               then ISNULL
-- 390848153
(
            cast(subq_0.c0 as TEXT)) else ISNULL
-- 390848153
(
            cast(subq_0.c0 as TEXT)) end
           else case when (select student_id from students)
               MOD
-- 695466127
 (select student_id from students)
               then ISNULL
-- 390848153
(
            cast(subq_0.c0 as TEXT)) else ISNULL
-- 390848153
(
            cast(subq_0.c0 as TEXT)) end
           end
         else case when ((select student_id2 from students)
               LIKE
-- 332238283
 cast(null as DOUBLE)) 
          and ((select student_id from students)
               >
-- 1528806445
 cast(null as DOUBLE)) then case when (select student_id from students)
               MOD
-- 695466127
 (select student_id from students)
               then ISNULL
-- 390848153
(
            cast(subq_0.c0 as TEXT)) else ISNULL
-- 390848153
(
            cast(subq_0.c0 as TEXT)) end
           else case when (select student_id from students)
               MOD
-- 695466127
 (select student_id from students)
               then ISNULL
-- 390848153
(
            cast(subq_0.c0 as TEXT)) else ISNULL
-- 390848153
(
            cast(subq_0.c0 as TEXT)) end
           end
         end
       =
-- 1779289672
 (select student_id from students)
      ), 

jennifer_1 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    (select student_id2 from students)
       as c2, 
    subq_2.c0 as c3, 
    subq_2.c0 as c4, 
    subq_2.c0 as c5, 
    subq_2.c0 as c6, 
    subq_2.c0 as c7
  from 
    (select  
          subq_1.c4 as c0
        from 
          (select  
                ref_3.student_id as c0, 
                ref_3.student_id2 as c1, 
                ref_3.student_id2 as c2, 
                ref_3.student_id as c3, 
                ref_3.student_id as c4, 
                ref_3.student_id as c5
              from 
                students as ref_3
              where cast(null as TEXT) LIKE
-- 332238283
 ref_3.student_id) as subq_1
        where (1<>1)) as subq_2
  where subq_2.c0 MOD
-- 695466127
 COALESCE
-- 978587665
(
      cast(cast(null as DOUBLE) as DOUBLE))), 

jennifer_2 AS (select  
    subq_3.c0 as c0, 
    subq_3.c4 as c1, 
    (select student_id from students)
       as c2, 
    subq_3.c3 as c3, 
    (select student_id2 from students)
       as c4
  from 
    (select  
          ref_4.student_id as c0, 
          ref_4.student_id2 as c1, 
          ref_4.student_id2 as c2, 
          ref_4.student_id2 as c3, 
          (select student_id2 from students)
             as c4, 
          ref_4.student_id as c5, 
          ref_4.student_id2 as c6, 
          ref_4.student_id2 as c7
        from 
          students as ref_4
        where ((((cast(null as DOUBLE) <>
-- 1000372555
 ref_4.student_id) 
                and (ref_4.student_id MOD
-- 695466127
 ref_4.student_id)) 
              and (29 is NULL)) 
            or (ref_4.student_id ==
-- 1916250774
 ref_4.student_id)) 
          or (EXISTS (
            select  
                ref_5.student_id2 as c0, 
                ref_5.student_id as c1, 
                ref_4.student_id2 as c2, 
                ref_4.student_id2 as c3
              from 
                students as ref_5
              where ref_4.student_id LIKE
-- 415522325
 ref_4.student_id))) as subq_3
  where subq_3.c0 !=
-- 242588954
 subq_3.c5), 

jennifer_3 AS (select  
    (select student_id from students)
       as c0
  from 
    students as ref_6
        inner join students as ref_7
        on (((ref_7.student_id is NULL) 
              or (ref_6.student_id LIKE
-- 415522325
 ref_7.student_id)) 
            or (ref_7.student_id >
-- 1528806445
 ref_6.student_id))
      inner join students as ref_8
        right join students as ref_9
        on (ref_9.student_id is NULL)
      on ((ref_9.student_id MOD
-- 695466127
 ref_6.student_id) 
          and (EXISTS (
            select  
                ref_10.student_id2 as c0, 
                ref_10.student_id2 as c1, 
                ref_10.student_id as c2, 
                ref_8.student_id as c3, 
                ref_9.student_id2 as c4, 
                ref_7.student_id as c5, 
                ref_6.student_id as c6, 
                ref_8.student_id2 as c7, 
                ref_6.student_id as c8, 
                (select student_id from students)
                   as c9, 
                20 as c10, 
                ref_8.student_id as c11, 
                ref_10.student_id as c12, 
                ref_6.student_id2 as c13
              from 
                students as ref_10
              where ref_6.student_id LIKE
-- 1799560997
 ref_7.student_id2)))
  where (ref_7.student_id <=
-- 1434322197
 ref_7.student_id) 
    and (ref_6.student_id is not NULL))
select  
    subq_4.c4 as c0, 
    subq_4.c2 as c1, 
    subq_4.c1 as c2, 
    subq_4.c0 as c3, 
    subq_4.c6 as c4
  from 
    (select  
          ref_11.student_id2 as c0, 
          ref_13.c0 as c1, 
          ref_12.c4 as c2, 
          ref_12.c0 as c3, 
          ref_11.student_id2 as c4, 
          ref_11.student_id2 as c5, 
          ref_12.c2 as c6, 
          ref_13.c0 as c7
        from 
          students as ref_11
              inner join jennifer_2 as ref_12
              on (ref_11.student_id <>
-- 1000372555
 ref_12.c2)
            inner join jennifer_0 as ref_13
              right join jennifer_0 as ref_14
              on (cast(null as DOUBLE) >
-- 1528806445
 cast(null as DOUBLE))
            on (EXISTS (
                select  
                    ref_15.c2 as c0, 
                    ref_15.c3 as c1
                  from 
                    jennifer_2 as ref_15
                  where ref_11.student_id <=
-- 1434322197
 ref_12.c0))
        where ref_12.c0 >=
-- 870305000
 ref_11.student_id) as subq_4
  where subq_4.c3 <=
-- 1434322197
 cast(nullif(UPPER
-- 107939561
(
        cast(subq_4.c3 as DOUBLE)),
      subq_4.c3) as DOUBLE)

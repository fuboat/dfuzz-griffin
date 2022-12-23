WITH 
jennifer_0 AS (select  
    subq_1.c2 as c0, 
    REPEAT
-- 355591844
(
      cast(subq_1.c3 as DOUBLE),
      cast(subq_1.c2 as DOUBLE)) as c1, 
    subq_1.c2 as c2
  from 
    (select  
          subq_0.c3 as c0, 
          subq_0.c0 as c1, 
          subq_0.c1 as c2, 
          subq_0.c1 as c3, 
          subq_0.c1 as c4, 
          99 as c5, 
          (select student_id from students)
             as c6, 
          (select student_id from students)
             as c7
        from 
          (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id as c1, 
                ref_0.student_id2 as c2, 
                ref_0.student_id as c3
              from 
                students as ref_0
              where (ref_0.student_id is not NULL) 
                and (ref_0.student_id <>
-- 1150738382
 ref_0.student_id)) as subq_0
        where subq_0.c1 <>
-- 1150738382
 subq_0.c3) as subq_1
  where subq_1.c2 LIKE
-- 1345816050
 subq_1.c0), 

jennifer_1 AS (select  
    subq_2.c3 as c0, 
    subq_2.c2 as c1, 
    subq_2.c3 as c2
  from 
    (select  
          ref_3.student_id2 as c0, 
          ref_2.student_id2 as c1, 
          ref_3.student_id2 as c2, 
          ref_1.student_id as c3, 
          ref_3.student_id as c4, 
          (select student_id2 from students)
             as c5, 
          ref_2.student_id as c6, 
          case when (ref_3.student_id <>
-- 1150738382
 ref_1.student_id) 
              or (EXISTS (
                select  
                    (select student_id2 from students)
                       as c0, 
                    ref_2.student_id2 as c1, 
                    ref_1.student_id2 as c2, 
                    ref_3.student_id2 as c3
                  from 
                    students as ref_5
                  where ref_2.student_id LIKE
-- 1345816050
 ref_3.student_id)) then ref_3.student_id else ref_3.student_id end
             as c7
        from 
          students as ref_1
              inner join students as ref_2
              on (ref_2.student_id is NULL)
            right join students as ref_3
            on (EXISTS (
                select  
                    ref_1.student_id as c0, 
                    ref_3.student_id2 as c1, 
                    ref_1.student_id2 as c2
                  from 
                    students as ref_4
                  where ref_2.student_id is not NULL))
        where (((EXISTS (
                select  
                    ref_3.student_id as c0, 
                    ref_1.student_id2 as c1, 
                    9 as c2, 
                    94 as c3, 
                    ref_1.student_id as c4, 
                    ref_6.student_id as c5, 
                    ref_1.student_id as c6, 
                    ref_1.student_id as c7, 
                    ref_2.student_id as c8
                  from 
                    students as ref_6
                  where ref_1.student_id MOD
-- 1434655159
 ref_6.student_id)) 
              and (ref_2.student_id is NULL)) 
            or ((1<>1))) 
          or (ref_1.student_id2 is NULL)) as subq_2
  where case when (subq_2.c7 <=
-- 1325599258
 subq_2.c7) 
        and (subq_2.c4 is not NULL) then case when subq_2.c1 LIKE
-- 655819068
 (select student_id2 from students)
             then subq_2.c7 else subq_2.c7 end
         else case when subq_2.c1 LIKE
-- 655819068
 (select student_id2 from students)
             then subq_2.c7 else subq_2.c7 end
         end
       LIKE
-- 1345816050
 subq_2.c7)
select  
    subq_3.c12 as c0, 
    subq_3.c5 as c1, 
    subq_3.c12 as c2
  from 
    (select  
          ref_10.student_id2 as c0, 
          ref_7.student_id as c1, 
          cast(nullif((select student_id from students)
              ,
            ref_11.c0) as DOUBLE) as c2, 
          ref_12.student_id2 as c3, 
          ref_10.student_id2 as c4, 
          ref_7.student_id2 as c5, 
          60 as c6, 
          ref_11.c1 as c7, 
          ref_7.student_id as c8, 
          ref_7.student_id as c9, 
          (select student_id from students)
             as c10, 
          ref_11.c2 as c11, 
          ref_10.student_id as c12, 
          case when ref_10.student_id >
-- 1835462166
 (select student_id from students)
                 then ref_10.student_id2 else ref_10.student_id2 end
             as c13, 
          ref_7.student_id as c14, 
          ref_10.student_id as c15, 
          ref_10.student_id2 as c16
        from 
          students as ref_7
                right join students as ref_8
                on (EXISTS (
                    select  
                        ref_7.student_id2 as c0, 
                        ref_7.student_id as c1, 
                        ref_7.student_id as c2, 
                        ref_8.student_id2 as c3, 
                        ref_7.student_id2 as c4, 
                        ref_7.student_id as c5, 
                        (select student_id from students)
                           as c6
                      from 
                        students as ref_9
                      where (1=1)))
              inner join students as ref_10
              on (ref_8.student_id = ref_10.student_id )
            inner join jennifer_1 as ref_11
              left join students as ref_12
              on (ref_11.c2 is NULL)
            on ((ref_11.c2 >
-- 1835462166
 ref_7.student_id) 
                or (ref_12.student_id <=
-- 1325599258
 ref_7.student_id))
        where ref_11.c0 >
-- 1835462166
 ref_7.student_id) as subq_3
  where EXISTS (
    select  
        ref_16.c1 as c0, 
        ref_13.student_id2 as c1, 
        (select student_id2 from students)
           as c2, 
        ref_16.c2 as c3, 
        ref_17.c1 as c4, 
        subq_3.c2 as c5, 
        ref_15.c0 as c6, 
        ref_16.c1 as c7
      from 
        students as ref_13
              inner join students as ref_14
              on (ref_14.student_id2 is not NULL)
            inner join jennifer_0 as ref_15
              inner join jennifer_1 as ref_16
              on (ref_15.c0 is NULL)
            on (((select student_id2 from students)
                     is not NULL) 
                and (subq_3.c10 <
-- 201389838
 subq_3.c9))
          inner join jennifer_0 as ref_17
          on (ref_15.c1 = ref_17.c1 )
      where cast(null as DOUBLE) <
-- 201389838
 ref_13.student_id)

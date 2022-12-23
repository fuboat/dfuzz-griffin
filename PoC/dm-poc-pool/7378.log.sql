WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c2 as c1
  from 
    (select  
          case when EXISTS (
              select  
                  ref_0.student_id2 as c0, 
                  ref_2.student_id as c1, 
                  ref_3.student_id2 as c2
                from 
                  students as ref_3
                where (((ref_3.student_id <
-- 243444543
 ref_0.student_id) 
                      and (ref_3.student_id LIKE
-- 890060908
 ref_2.student_id2)) 
                    and (EXISTS (
                      select  
                          ref_1.student_id as c0, 
                          ref_1.student_id as c1
                        from 
                          students as ref_4
                        where ref_3.student_id2 LIKE
-- 1189256387
 ref_4.student_id))) 
                  and (ref_1.student_id is not NULL)) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_1.student_id as c1, 
          ref_2.student_id as c2, 
          ref_2.student_id2 as c3
        from 
          students as ref_0
            right join students as ref_1
              inner join students as ref_2
              on (ref_2.student_id2 is NULL)
            on ((((ref_2.student_id2 LIKE
-- 1189256387
 cast(null as DOUBLE)) 
                    and (ref_0.student_id <
-- 243444543
 ref_2.student_id)) 
                  and (ref_2.student_id <>
-- 159897004
 ref_1.student_id)) 
                or (((1=1)) 
                  and (ref_0.student_id <
-- 243444543
 (select student_id from students)
                      )))
        where (ref_2.student_id >=
-- 879683501
 ref_0.student_id) 
          or (ref_2.student_id <
-- 243444543
 ref_2.student_id)) as subq_0
  where (subq_0.c0 MOD
-- 355126162
 subq_0.c0) 
    and (subq_0.c0 >=
-- 879683501
 subq_0.c2)), 

jennifer_1 AS (select  
    ref_5.student_id2 as c0, 
    ref_5.student_id as c1, 
    case when ref_5.student_id <>
-- 159897004
 ref_5.student_id then ref_5.student_id else ref_5.student_id end
       as c2, 
    ref_5.student_id2 as c3
  from 
    students as ref_5
  where ref_5.student_id is not NULL), 

jennifer_2 AS (select  
    subq_1.c0 as c0, 
    subq_1.c13 as c1
  from 
    (select  
          ref_7.student_id as c0, 
          ref_9.student_id as c1, 
          ref_6.student_id2 as c2, 
          ref_9.student_id as c3, 
          ref_8.student_id as c4, 
          ref_7.student_id as c5, 
          ref_7.student_id as c6, 
          LEN
-- 1973914398
(
            cast(ref_6.student_id2 as TEXT)) as c7, 
          ref_7.student_id2 as c8, 
          ref_7.student_id2 as c9, 
          ref_7.student_id as c10, 
          ref_6.student_id as c11, 
          ref_7.student_id2 as c12, 
          ref_9.student_id2 as c13, 
          ref_8.student_id2 as c14, 
          ref_9.student_id2 as c15, 
          47 as c16, 
          ref_6.student_id as c17, 
          ref_9.student_id2 as c18, 
          ref_8.student_id as c19, 
          ref_6.student_id2 as c20, 
          ref_9.student_id as c21, 
          ref_6.student_id as c22
        from 
          students as ref_6
            right join students as ref_7
                inner join students as ref_8
                on ((ref_8.student_id2 LIKE
-- 1769615304
 ref_7.student_id2) 
                    and ((1=1)))
              right join students as ref_9
              on ((EXISTS (
                    select  
                        ref_8.student_id2 as c0, 
                        ref_7.student_id2 as c1, 
                        ref_7.student_id2 as c2, 
                        ref_8.student_id2 as c3, 
                        ref_8.student_id as c4
                      from 
                        students as ref_10
                      where (1<>1))) 
                  and ((ref_7.student_id2 LIKE
-- 1769615304
 ref_9.student_id2) 
                    or (ref_8.student_id LIKE
-- 890060908
 ref_9.student_id2)))
            on (ref_9.student_id <=
-- 2045064825
 ref_9.student_id)
        where (select student_id from students)
             =
-- 188043983
 cast(null as DOUBLE)) as subq_1
  where (subq_1.c22 is not NULL) 
    or (subq_1.c18 LIKE
-- 1769615304
 subq_1.c15)), 

jennifer_3 AS (select  
    case when ref_11.student_id <>
-- 159897004
 ref_11.student_id then ref_11.student_id else ref_11.student_id end
       as c0, 
    ref_11.student_id as c1, 
    ref_11.student_id as c2, 
    ref_11.student_id2 as c3
  from 
    students as ref_11
  where IDENT_SEED
-- 1154499430
(
      cast(ref_11.student_id2 as TEXT)) is NULL)
select  
    subq_2.c2 as c0, 
    subq_2.c1 as c1
  from 
    (select  
          case when (ref_13.c3 is not NULL) 
              or ((ref_14.student_id is NULL) 
                and (ref_14.student_id <>
-- 159897004
 ref_15.c0)) then ref_13.c2 else ref_13.c2 end
             as c0, 
          ref_13.c0 as c1, 
          ref_15.c0 as c2
        from 
          jennifer_2 as ref_12
                left join jennifer_1 as ref_13
                on (ref_13.c0 is NULL)
              inner join students as ref_14
              on (ref_14.student_id is not NULL)
            inner join jennifer_0 as ref_15
            on (ref_14.student_id2 LIKE
-- 1769615304
 ref_12.c1)
        where (1<>1)) as subq_2
  where (subq_2.c0 MOD
-- 355126162
 subq_2.c0) 
    or (subq_2.c0 >
-- 228698447
 subq_2.c2)

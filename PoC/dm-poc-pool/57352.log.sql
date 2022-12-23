WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          ref_0.student_id2 as c0
        from 
          students as ref_0
        where (ref_0.student_id LIKE
-- 607045196
 ref_0.student_id) 
          and ((ref_0.student_id ==
-- 15694469
 (select student_id from students)
                ) 
            and ((ref_0.student_id2 is not NULL) 
              and (((ref_0.student_id LIKE
-- 607045196
 ref_0.student_id) 
                  and (((1<>1)) 
                    or (ref_0.student_id LIKE
-- 607045196
 ref_0.student_id))) 
                or (ref_0.student_id LIKE
-- 1169638149
 ref_0.student_id2))))) as subq_0
  where case when ((1<>1)) 
        and (subq_0.c0 LIKE
-- 415257294
 subq_0.c0) then case when subq_0.c0 LIKE
-- 415257294
 subq_0.c0 then case when cast(null as DOUBLE) =
-- 208010348
 (select student_id from students)
               then (select student_id from students)
             else (select student_id from students)
             end
           else case when cast(null as DOUBLE) =
-- 208010348
 (select student_id from students)
               then (select student_id from students)
             else (select student_id from students)
             end
           end
         else case when subq_0.c0 LIKE
-- 415257294
 subq_0.c0 then case when cast(null as DOUBLE) =
-- 208010348
 (select student_id from students)
               then (select student_id from students)
             else (select student_id from students)
             end
           else case when cast(null as DOUBLE) =
-- 208010348
 (select student_id from students)
               then (select student_id from students)
             else (select student_id from students)
             end
           end
         end
       !=
-- 769078574
 (select student_id from students)
      ), 

jennifer_1 AS (select  
    subq_1.c7 as c0, 
    subq_1.c7 as c1, 
    subq_1.c4 as c2, 
    subq_1.c2 as c3, 
    subq_1.c1 as c4, 
    subq_1.c5 as c5, 
    cast(coalesce(subq_1.c2,
      subq_1.c0) as DOUBLE) as c6, 
    subq_1.c6 as c7, 
    subq_1.c1 as c8, 
    subq_1.c2 as c9, 
    subq_1.c7 as c10, 
    subq_1.c1 as c11, 
    subq_1.c8 as c12, 
    subq_1.c2 as c13
  from 
    (select  
          ref_3.student_id as c0, 
          ref_2.student_id2 as c1, 
          ref_2.student_id as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id2 as c4, 
          ref_3.student_id2 as c5, 
          ref_3.student_id2 as c6, 
          ref_2.student_id2 as c7, 
          case when EXISTS (
              select  
                  ref_4.student_id as c0, 
                  ref_4.student_id2 as c1, 
                  ref_2.student_id as c2, 
                  ref_2.student_id as c3, 
                  ref_3.student_id as c4, 
                  ref_1.student_id2 as c5, 
                  ref_3.student_id2 as c6, 
                  ref_4.student_id as c7, 
                  ref_2.student_id as c8
                from 
                  students as ref_4
                where ((ref_1.student_id =
-- 208010348
 ref_3.student_id) 
                    and (ref_4.student_id =
-- 208010348
 ref_1.student_id)) 
                  and ((ref_4.student_id LIKE
-- 607045196
 ref_3.student_id) 
                    or ((EXISTS (
                        select  
                            ref_3.student_id as c0, 
                            ref_4.student_id2 as c1, 
                            ref_5.student_id2 as c2, 
                            (select student_id2 from students)
                               as c3, 
                            ref_1.student_id2 as c4, 
                            21 as c5, 
                            ref_2.student_id as c6, 
                            ref_2.student_id2 as c7, 
                            ref_3.student_id as c8, 
                            ref_3.student_id as c9, 
                            (select student_id2 from students)
                               as c10, 
                            ref_1.student_id2 as c11, 
                            (select student_id2 from students)
                               as c12, 
                            ref_3.student_id as c13, 
                            ref_3.student_id as c14, 
                            ref_3.student_id2 as c15, 
                            ref_4.student_id as c16
                          from 
                            students as ref_5
                          where ref_5.student_id is not NULL)) 
                      and ((ref_3.student_id <
-- 293887285
 ref_3.student_id) 
                        and (ref_3.student_id is NULL))))) then ref_3.student_id else ref_3.student_id end
             as c8
        from 
          students as ref_1
            inner join students as ref_2
              right join students as ref_3
              on (ref_2.student_id >=
-- 17817277
 ref_2.student_id)
            on ((ref_2.student_id ==
-- 15694469
 ref_1.student_id) 
                and ((1<>1)))
        where ref_3.student_id LIKE
-- 1169638149
 (select student_id2 from students)
            ) as subq_1
  where subq_1.c0 >
-- 817126916
 ASCII
-- 761919641
(
      cast(subq_1.c8 as DOUBLE))), 

jennifer_2 AS (select  
    ref_6.student_id2 as c0, 
    ref_6.student_id2 as c1
  from 
    students as ref_6
  where 28 is not NULL), 

jennifer_3 AS (select  
    subq_3.c1 as c0
  from 
    (select  
          case when subq_2.c7 =
-- 208010348
 subq_2.c7 then subq_2.c5 else subq_2.c5 end
             as c0, 
          case when (cast(null as DOUBLE) <>
-- 470546534
 subq_2.c0) 
              and (subq_2.c6 is not NULL) then subq_2.c0 else subq_2.c0 end
             as c1, 
          subq_2.c0 as c2, 
          subq_2.c5 as c3, 
          subq_2.c1 as c4
        from 
          (select  
                ref_7.student_id as c0, 
                ref_7.student_id as c1, 
                ref_7.student_id as c2, 
                ref_7.student_id2 as c3, 
                ref_7.student_id as c4, 
                ref_7.student_id2 as c5, 
                ref_7.student_id as c6, 
                ref_7.student_id as c7
              from 
                students as ref_7
              where ((ref_7.student_id >
-- 817126916
 ref_7.student_id) 
                  or ((ref_7.student_id ==
-- 15694469
 ref_7.student_id) 
                    or (EXISTS (
                      select  
                          ref_7.student_id2 as c0
                        from 
                          students as ref_8
                        where (1<>1))))) 
                or (ref_7.student_id >=
-- 17817277
 ref_7.student_id)) as subq_2
        where (1=1)) as subq_3
  where subq_3.c2 >=
-- 17817277
 subq_3.c4), 

jennifer_4 AS (select  
    case when (subq_4.c7 >
-- 817126916
 subq_4.c8) 
        or (((subq_4.c7 >
-- 817126916
 subq_4.c9) 
            and (subq_4.c6 =
-- 208010348
 subq_4.c8)) 
          or ((subq_4.c8 >
-- 817126916
 cast(null as DOUBLE)) 
            or ((1=1)))) then subq_4.c14 else subq_4.c14 end
       as c0, 
    subq_4.c2 as c1, 
    (select student_id from students)
       as c2, 
    (select student_id2 from students)
       as c3, 
    subq_4.c8 as c4, 
    subq_4.c8 as c5, 
    subq_4.c0 as c6, 
    case when case when subq_4.c8 <>
-- 470546534
 subq_4.c13 then subq_4.c13 else subq_4.c13 end
           is NULL then subq_4.c14 else subq_4.c14 end
       as c7, 
    subq_4.c14 as c8, 
    subq_4.c4 as c9
  from 
    (select  
          ref_9.student_id as c0, 
          ref_9.student_id2 as c1, 
          ref_9.student_id as c2, 
          ref_9.student_id2 as c3, 
          ref_9.student_id as c4, 
          ASCII
-- 184725459
(
            cast(ref_9.student_id2 as TEXT)) as c5, 
          ref_9.student_id as c6, 
          ref_9.student_id as c7, 
          ref_9.student_id as c8, 
          ref_9.student_id as c9, 
          ref_9.student_id2 as c10, 
          ref_9.student_id2 as c11, 
          31 as c12, 
          ref_9.student_id as c13, 
          ref_9.student_id2 as c14
        from 
          students as ref_9
        where ref_9.student_id2 is not NULL) as subq_4
  where (((subq_4.c6 <>
-- 470546534
 cast(nullif(subq_4.c5,
            subq_4.c5) as DOUBLE)) 
        or ((1<>1))) 
      and (subq_4.c2 LIKE
-- 607045196
 subq_4.c9)) 
    and ((subq_4.c11 LIKE
-- 415257294
 subq_4.c11) 
      or (subq_4.c8 is not NULL)))
select  
    subq_5.c0 as c0, 
    subq_5.c0 as c1, 
    subq_5.c0 as c2
  from 
    (select  
          ref_13.c8 as c0
        from 
          jennifer_1 as ref_10
              right join jennifer_1 as ref_11
                  right join jennifer_3 as ref_12
                  on ((1=1))
                inner join jennifer_4 as ref_13
                on (ref_12.c0 = ref_13.c1 )
              on (ref_10.c13 <>
-- 470546534
 ref_13.c1)
            right join students as ref_14
            on (ref_10.c9 >
-- 817126916
 ref_13.c1)
        where (1=1)) as subq_5
  where cast(null as DOUBLE) LIKE
-- 607045196
 cast(null as DOUBLE)

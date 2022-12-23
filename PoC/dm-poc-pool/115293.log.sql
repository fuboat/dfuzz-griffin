WITH 
jennifer_0 AS (select  
    subq_0.c4 as c0, 
    subq_0.c2 as c1, 
    subq_0.c5 as c2, 
    subq_0.c1 as c3, 
    case when subq_0.c3 is NULL then subq_0.c1 else subq_0.c1 end
       as c4, 
    subq_0.c4 as c5, 
    subq_0.c7 as c6, 
    subq_0.c7 as c7, 
    subq_0.c6 as c8, 
    subq_0.c7 as c9, 
    subq_0.c2 as c10, 
    subq_0.c7 as c11, 
    subq_0.c6 as c12, 
    BIT_LENGTH
-- 979581659
(
      cast(subq_0.c3 as TEXT)) as c13, 
    subq_0.c5 as c14, 
    case when LENGTH
-- 220605494
(
          cast(subq_0.c2 as TEXT)) <>
-- 1704858606
 (select student_id from students)
           then subq_0.c3 else subq_0.c3 end
       as c15, 
    subq_0.c6 as c16, 
    subq_0.c0 as c17, 
    subq_0.c7 as c18, 
    subq_0.c5 as c19
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_1.student_id2 as c1, 
                  ref_1.student_id2 as c2, 
                  (select student_id from students)
                     as c3, 
                  (select student_id2 from students)
                     as c4
                from 
                  students as ref_1
                where ref_0.student_id2 LIKE
-- 1404678859
 cast(null as TEXT)) then ref_0.student_id2 else ref_0.student_id2 end
             as c6, 
          74 as c7
        from 
          students as ref_0
        where (select student_id2 from students)
             LIKE
-- 1336720835
 ref_0.student_id) as subq_0
  where case when EXISTS (
        select  
            ref_2.student_id2 as c0, 
            subq_0.c6 as c1, 
            ref_3.student_id2 as c2, 
            ref_2.student_id as c3, 
            subq_0.c6 as c4, 
            ref_3.student_id as c5, 
            ref_3.student_id2 as c6, 
            subq_0.c6 as c7, 
            ref_2.student_id2 as c8, 
            ref_3.student_id as c9, 
            ref_2.student_id as c10, 
            ref_2.student_id as c11, 
            subq_0.c3 as c12, 
            ref_2.student_id as c13, 
            ref_3.student_id2 as c14, 
            subq_0.c1 as c15, 
            ref_3.student_id as c16, 
            ref_3.student_id as c17, 
            85 as c18, 
            ref_3.student_id as c19, 
            ref_2.student_id2 as c20, 
            ref_3.student_id2 as c21, 
            subq_0.c0 as c22, 
            subq_0.c4 as c23, 
            subq_0.c4 as c24
          from 
            students as ref_2
              right join students as ref_3
              on (ref_2.student_id >=
-- 1825680229
 ref_2.student_id)
          where ref_2.student_id LIKE
-- 604209675
 ref_2.student_id) then case when NULLIF
-- 878837568
(
            cast(cast(null as DOUBLE) as DOUBLE),
            cast((select student_id from students)
               as DOUBLE)) ==
-- 1504573876
 cast(null as DOUBLE) then (select student_id from students)
           else (select student_id from students)
           end
         else case when NULLIF
-- 878837568
(
            cast(cast(null as DOUBLE) as DOUBLE),
            cast((select student_id from students)
               as DOUBLE)) ==
-- 1504573876
 cast(null as DOUBLE) then (select student_id from students)
           else (select student_id from students)
           end
         end
       <>
-- 1704858606
 LCASE
-- 546772124
(
      cast(subq_0.c3 as TEXT))), 

jennifer_1 AS (select  
    ref_8.student_id2 as c0
  from 
    (select  
              (select student_id from students)
                 as c0, 
              ref_4.student_id2 as c1
            from 
              students as ref_4
            where ref_4.student_id2 is NULL) as subq_1
        inner join students as ref_5
        on (subq_1.c0 !=
-- 545089965
 subq_1.c0)
      right join students as ref_6
          right join students as ref_7
            right join students as ref_8
              right join students as ref_9
              on (ref_8.student_id2 is NULL)
            on (ref_7.student_id LIKE
-- 126769166
 ref_8.student_id2)
          on (((EXISTS (
                  select  
                      ref_8.student_id2 as c0, 
                      ref_8.student_id as c1, 
                      ref_9.student_id2 as c2, 
                      ref_7.student_id2 as c3, 
                      ref_6.student_id2 as c4, 
                      ref_10.student_id as c5, 
                      ref_6.student_id2 as c6
                    from 
                      students as ref_10
                    where ref_7.student_id <
-- 1354205010
 ref_6.student_id)) 
                and ((select student_id from students)
                     <=
-- 1774700216
 ref_9.student_id)) 
              or (ref_7.student_id is not NULL))
        right join students as ref_11
                  inner join students as ref_12
                  on ((ref_11.student_id !=
-- 545089965
 ref_12.student_id) 
                      and ((ref_12.student_id2 LIKE
-- 1404678859
 ref_11.student_id2) 
                        and ((1=1))))
                inner join students as ref_13
                on (ref_13.student_id is NULL)
              left join students as ref_14
              on (ref_14.student_id >
-- 1597070757
 ref_11.student_id)
            inner join students as ref_15
              inner join students as ref_16
                right join students as ref_17
                on (ref_16.student_id = ref_17.student_id )
              on (ref_17.student_id2 is NULL)
            on ((ref_12.student_id is NULL) 
                and (ref_12.student_id <
-- 1354205010
 ref_11.student_id))
          left join students as ref_18
          on (ref_15.student_id >=
-- 1825680229
 ref_15.student_id)
        on (ref_17.student_id MOD
-- 1016300961
 ref_14.student_id)
      on (ref_6.student_id >
-- 1597070757
 cast(nullif(ref_8.student_id,
            ref_17.student_id) as DOUBLE))
  where (1=1)), 

jennifer_2 AS (select  
    ref_19.student_id as c0, 
    ref_19.student_id as c1, 
    ref_19.student_id2 as c2, 
    ref_19.student_id2 as c3, 
    ref_19.student_id as c4, 
    ref_19.student_id2 as c5, 
    ref_19.student_id as c6, 
    ref_19.student_id2 as c7, 
    ref_19.student_id2 as c8, 
    case when EXISTS (
        select  
            ref_19.student_id2 as c0, 
            ref_19.student_id as c1, 
            ref_19.student_id2 as c2, 
            (select student_id from students)
               as c3, 
            ref_20.student_id2 as c4, 
            ref_20.student_id2 as c5, 
            ref_20.student_id2 as c6
          from 
            students as ref_20
          where ref_19.student_id <=
-- 1774700216
 ref_19.student_id) then ref_19.student_id else ref_19.student_id end
       as c9, 
    ref_19.student_id as c10
  from 
    students as ref_19
  where (select student_id from students)
       LIKE
-- 126769166
 ref_19.student_id2), 

jennifer_3 AS (select  
    cast(coalesce(ref_21.student_id2,
      ref_21.student_id2) as TEXT) as c0, 
    ref_21.student_id as c1, 
    ref_21.student_id as c2, 
    case when ref_21.student_id MOD
-- 1016300961
 ref_21.student_id then ref_21.student_id else ref_21.student_id end
       as c3, 
    (select student_id from students)
       as c4, 
    ref_21.student_id as c5
  from 
    students as ref_21
  where ref_21.student_id <=
-- 1774700216
 ref_21.student_id)
select  
    subq_2.c4 as c0, 
    subq_2.c5 as c1
  from 
    (select  
          ref_22.c5 as c0, 
          ref_25.c6 as c1, 
          (select student_id from students)
             as c2, 
          ref_23.c4 as c3, 
          ref_25.c13 as c4, 
          ref_24.c0 as c5
        from 
          jennifer_3 as ref_22
              left join jennifer_3 as ref_23
              on (ref_23.c4 =
-- 303256490
 ref_23.c3)
            inner join jennifer_0 as ref_24
              inner join jennifer_0 as ref_25
              on ((((((1=1)) 
                        and (EXISTS (
                          select  
                              ref_25.c13 as c0
                            from 
                              students as ref_26
                            where (select student_id from students)
                                 LIKE
-- 604209675
 ref_26.student_id))) 
                      and (ref_24.c13 ==
-- 1504573876
 ref_24.c13)) 
                    or (ref_24.c13 MOD
-- 1016300961
 cast(null as DOUBLE))) 
                  or ((1=1)))
            on ((1<>1))
        where (select student_id from students)
             is NULL) as subq_2
  where subq_2.c4 <>
-- 1704858606
 subq_2.c3

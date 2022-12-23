WITH 
jennifer_0 AS (select  
    ref_3.student_id as c0, 
    ref_5.student_id as c1, 
    case when (ref_8.student_id <
-- 1123716509
 ref_3.student_id) 
        and (40 is not NULL) then ref_8.student_id else ref_8.student_id end
       as c2, 
    ref_8.student_id as c3, 
    ref_3.student_id as c4, 
    IFNULL
-- 777134495
(
      cast(ref_7.student_id as DOUBLE),
      cast((select student_id from students)
         as DOUBLE)) as c5, 
    ref_5.student_id as c6, 
    ref_12.student_id as c7, 
    case when (((ref_8.student_id <
-- 1123716509
 ref_7.student_id) 
            or (((select student_id from students)
                   !=
-- 1665676898
 ref_10.student_id) 
              or (((1=1)) 
                or (ref_10.student_id <
-- 1123716509
 ref_10.student_id)))) 
          or (((EXISTS (
                select  
                    ref_9.student_id as c0, 
                    ref_8.student_id as c1, 
                    ref_11.student_id as c2, 
                    ref_1.student_id as c3
                  from 
                    students as ref_15
                  where ref_0.student_id >=
-- 817482649
 ref_2.student_id)) 
              and (ref_7.student_id LIKE
-- 64317458
 ref_6.student_id)) 
            or (ref_11.student_id !=
-- 1665676898
 ref_6.student_id))) 
        and (ref_6.student_id >=
-- 817482649
 ref_9.student_id) then ref_7.student_id else ref_7.student_id end
       as c8, 
    ref_13.student_id as c9, 
    ref_7.student_id as c10, 
    ref_1.student_id as c11
  from 
    students as ref_0
        inner join students as ref_1
          left join students as ref_2
            inner join students as ref_3
              left join students as ref_4
              on ((1<>1))
            on (((1=1)) 
                or (ref_2.student_id >
-- 1845299958
 ref_2.student_id))
          on ((((1<>1)) 
                or ((1<>1))) 
              or (ref_1.student_id <
-- 1123716509
 ref_1.student_id))
        on (cast(null as DOUBLE) >=
-- 817482649
 ref_1.student_id)
      left join students as ref_5
          inner join students as ref_6
              inner join students as ref_7
              on (ref_6.student_id = ref_7.student_id )
            right join students as ref_8
            on (ref_7.student_id = ref_8.student_id )
          on (ref_5.student_id = ref_7.student_id )
        right join students as ref_9
          inner join students as ref_10
                left join students as ref_11
                on ((1<>1))
              right join students as ref_12
              on (ref_11.student_id = ref_12.student_id )
            right join students as ref_13
            on (((1<>1)) 
                or (ref_10.student_id is not NULL))
          on (EXISTS (
              select  
                  ref_11.student_id as c0, 
                  ref_12.student_id as c1, 
                  ref_11.student_id as c2, 
                  ref_12.student_id as c3
                from 
                  students as ref_14
                where ref_10.student_id >=
-- 817482649
 ref_14.student_id))
        on (ref_9.student_id <>
-- 2063018202
 ref_11.student_id)
      on ((ref_1.student_id =
-- 257164626
 ref_2.student_id) 
          or (ref_9.student_id <
-- 1123716509
 ref_5.student_id))
  where ref_7.student_id <
-- 1123716509
 case when ref_9.student_id ==
-- 356341138
 ref_0.student_id then ASCII
-- 775496414
(
        cast(ref_3.student_id as DOUBLE)) else ASCII
-- 775496414
(
        cast(ref_3.student_id as DOUBLE)) end
      ), 

jennifer_1 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2
  from 
    (select  
          case when EXISTS (
              select  
                  91 as c0, 
                  ref_17.student_id as c1, 
                  ref_17.student_id as c2, 
                  (select student_id from students)
                     as c3, 
                  ref_16.student_id as c4
                from 
                  students as ref_17
                where (((((1=1)) 
                        or (ref_16.student_id <>
-- 2063018202
 ref_16.student_id)) 
                      and ((((1=1)) 
                          and (ref_16.student_id LIKE
-- 64317458
 ref_17.student_id)) 
                        and ((ref_16.student_id <=
-- 1764756387
 ref_17.student_id) 
                          and ((((ref_16.student_id <>
-- 2063018202
 ref_17.student_id) 
                                or (ref_17.student_id !=
-- 1665676898
 ref_17.student_id)) 
                              and (ref_17.student_id LIKE
-- 64317458
 ref_16.student_id)) 
                            or (ref_16.student_id LIKE
-- 64317458
 ref_17.student_id))))) 
                    or (ref_17.student_id !=
-- 1665676898
 ref_17.student_id)) 
                  or (ref_17.student_id LIKE
-- 64317458
 ref_16.student_id)) then ref_16.student_id else ref_16.student_id end
             as c0
        from 
          students as ref_16
        where EXISTS (
          select  
              ref_18.student_id as c0, 
              ref_19.student_id as c1
            from 
              students as ref_18
                left join students as ref_19
                  right join students as ref_20
                  on (ref_20.student_id MOD
-- 1840735668
 ref_19.student_id)
                on ((1=1))
            where ref_16.student_id ==
-- 356341138
 ref_20.student_id)) as subq_0
  where subq_0.c0 <>
-- 2063018202
 subq_0.c0), 

jennifer_2 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    case when (((select student_id from students)
               <=
-- 1764756387
 subq_1.c0) 
          and ((1=1))) 
        or ((subq_1.c0 LIKE
-- 64317458
 subq_1.c0) 
          or (subq_1.c0 <=
-- 1764756387
 subq_1.c0)) then subq_1.c0 else subq_1.c0 end
       as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    (select student_id from students)
       as c5, 
    subq_1.c0 as c6, 
    MOD
-- 625938445
(
      cast(subq_1.c0 as DOUBLE),
      cast(subq_1.c0 as DOUBLE)) as c7, 
    subq_1.c0 as c8, 
    subq_1.c0 as c9
  from 
    (select  
          ref_24.student_id as c0
        from 
          students as ref_21
              right join students as ref_22
              on (ref_22.student_id ==
-- 356341138
 ref_21.student_id)
            right join students as ref_23
              inner join students as ref_24
                right join students as ref_25
                on (ref_24.student_id = ref_25.student_id )
              on (ref_23.student_id = ref_24.student_id )
            on (ref_22.student_id >
-- 1845299958
 ref_24.student_id)
        where ref_22.student_id ==
-- 356341138
 ref_22.student_id) as subq_1
  where subq_1.c0 >=
-- 817482649
 subq_1.c0)
select  
    subq_2.c0 as c0, 
    ref_28.c1 as c1, 
    ref_29.c1 as c2, 
    (select student_id from students)
       as c3, 
    case when ref_31.c0 is not NULL then case when ref_35.c5 =
-- 257164626
 ref_31.c3 then ref_32.c7 else ref_32.c7 end
         else case when ref_35.c5 =
-- 257164626
 ref_31.c3 then ref_32.c7 else ref_32.c7 end
         end
       as c4, 
    ref_31.c4 as c5, 
    (select student_id from students)
       as c6, 
    ref_29.c5 as c7, 
    ref_31.c1 as c8, 
    ref_27.student_id as c9, 
    ref_27.student_id as c10, 
    ref_31.c3 as c11, 
    ref_32.c1 as c12, 
    case when (1=1) then ref_36.student_id else ref_36.student_id end
       as c13, 
    ref_31.c9 as c14, 
    ref_35.c1 as c15, 
    ref_33.student_id as c16
  from 
    (select  
              ref_26.c0 as c0
            from 
              jennifer_1 as ref_26
            where ref_26.c1 <=
-- 1764756387
 ref_26.c2) as subq_2
        right join students as ref_27
                inner join jennifer_0 as ref_28
                on ((((select student_id from students)
                           is NULL) 
                      and (((ref_28.c9 !=
-- 1665676898
 ref_28.c8) 
                          or ((ref_28.c9 =
-- 257164626
 ref_27.student_id) 
                            and (ref_28.c11 MOD
-- 1840735668
 (select student_id from students)
                                ))) 
                        or (((1<>1)) 
                          or (ref_28.c9 !=
-- 1665676898
 ref_28.c3)))) 
                    and ((1=1)))
              inner join jennifer_2 as ref_29
              on (ref_28.c6 = ref_29.c0 )
            inner join jennifer_1 as ref_30
                inner join jennifer_2 as ref_31
                on (ref_30.c2 ==
-- 356341138
 ref_31.c0)
              right join jennifer_0 as ref_32
              on (ref_32.c9 >
-- 1845299958
 ref_32.c2)
            on (ref_31.c7 is NULL)
          inner join students as ref_33
          on (((ref_31.c9 <
-- 1123716509
 ref_28.c6) 
                and (ref_31.c3 <>
-- 2063018202
 (select student_id from students)
                    )) 
              and (ref_27.student_id is NULL))
        on (EXISTS (
            select  
                ref_29.c4 as c0, 
                ref_32.c2 as c1, 
                ref_33.student_id as c2, 
                (select student_id from students)
                   as c3, 
                ref_34.student_id as c4, 
                subq_2.c0 as c5, 
                subq_2.c0 as c6, 
                ref_29.c8 as c7, 
                ref_33.student_id as c8, 
                ref_31.c9 as c9, 
                ref_33.student_id as c10, 
                ref_28.c2 as c11, 
                ref_29.c2 as c12, 
                ref_28.c4 as c13, 
                ref_30.c1 as c14, 
                ref_31.c0 as c15, 
                ref_31.c6 as c16
              from 
                students as ref_34
              where ref_30.c2 MOD
-- 1840735668
 ref_30.c0))
      right join jennifer_2 as ref_35
        inner join students as ref_36
        on ((1<>1))
      on (ref_27.student_id = ref_36.student_id )
  where (ref_32.c8 >=
-- 817482649
 ref_28.c7) 
    or ((select student_id from students)
         =
-- 257164626
 ref_29.c8)

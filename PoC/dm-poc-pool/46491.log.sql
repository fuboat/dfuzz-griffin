WITH 
jennifer_0 AS (select  
    ref_9.student_id2 as c0, 
    ref_1.student_id2 as c1, 
    ref_0.student_id2 as c2, 
    ref_9.student_id2 as c3, 
    ref_0.student_id as c4, 
    subq_0.c0 as c5, 
    ref_0.student_id as c6, 
    case when ref_7.student_id is not NULL then ref_5.student_id else ref_5.student_id end
       as c7, 
    ref_5.student_id2 as c8
  from 
    students as ref_0
              right join students as ref_1
                left join students as ref_2
                on (ref_1.student_id2 LIKE
-- 110993018
 ref_1.student_id)
              on (ref_0.student_id = ref_2.student_id )
            inner join students as ref_3
            on (ref_0.student_id = ref_3.student_id )
          inner join students as ref_4
            right join students as ref_5
            on (ref_4.student_id2 LIKE
-- 2131058752
 ref_5.student_id2)
          on (((1=1)) 
              and ((ref_4.student_id MOD
-- 493886463
 (select student_id from students)
                    ) 
                or (((select student_id from students)
                       <>
-- 1764892438
 ref_3.student_id) 
                  or (ref_4.student_id LIKE
-- 2145854098
 ref_5.student_id))))
        left join (select  
                ref_6.student_id2 as c0
              from 
                students as ref_6
              where (1=1)) as subq_0
          left join students as ref_7
          on ((((1=1)) 
                and (((1<>1)) 
                  and (subq_0.c0 is not NULL))) 
              or (ref_7.student_id ==
-- 1031207394
 cast(null as DOUBLE)))
        on (((select student_id from students)
                 LIKE
-- 2145854098
 ref_3.student_id) 
            or (ref_1.student_id !=
-- 464837581
 ref_2.student_id))
      inner join students as ref_8
        left join students as ref_9
        on (EXISTS (
            select  
                ref_9.student_id2 as c0, 
                ref_10.student_id2 as c1, 
                ref_9.student_id as c2, 
                ref_10.student_id as c3, 
                ref_8.student_id as c4, 
                ref_9.student_id as c5, 
                ref_8.student_id as c6, 
                ref_10.student_id2 as c7, 
                ref_10.student_id2 as c8, 
                ref_8.student_id as c9, 
                ref_10.student_id as c10, 
                ref_10.student_id2 as c11, 
                ref_9.student_id as c12, 
                52 as c13, 
                (select student_id from students)
                   as c14, 
                ref_9.student_id as c15
              from 
                students as ref_10
              where ref_10.student_id >=
-- 707184680
 ref_8.student_id))
      on (ref_9.student_id2 is not NULL)
  where ref_3.student_id >=
-- 707184680
 ref_7.student_id), 

jennifer_1 AS (select  
    ISNULL
-- 409098738
(
      cast(ref_22.student_id as DOUBLE),
      cast(case when (ref_32.student_id is NULL) 
          and ((ref_23.student_id is NULL) 
            and (ref_31.student_id =
-- 764851988
 ref_31.student_id)) then ref_16.student_id else ref_16.student_id end
         as DOUBLE)) as c0, 
    ref_14.student_id as c1, 
    (select student_id from students)
       as c2
  from 
    students as ref_11
              inner join students as ref_12
              on (EXISTS (
                  select  
                      (select student_id2 from students)
                         as c0, 
                      ref_13.student_id as c1, 
                      (select student_id from students)
                         as c2
                    from 
                      students as ref_13
                    where (ref_11.student_id is not NULL) 
                      and (ref_13.student_id >
-- 306851320
 ref_11.student_id)))
            inner join students as ref_14
              right join students as ref_15
              on ((ref_14.student_id >=
-- 707184680
 ref_15.student_id) 
                  and ((ref_15.student_id !=
-- 464837581
 ref_15.student_id) 
                    and ((1=1))))
            on (ref_11.student_id >
-- 306851320
 ref_12.student_id)
          left join students as ref_16
                inner join students as ref_17
                on (EXISTS (
                    select  
                        ref_17.student_id2 as c0, 
                        ref_17.student_id as c1, 
                        ref_18.student_id as c2, 
                        ref_17.student_id2 as c3
                      from 
                        students as ref_18
                      where ref_18.student_id >
-- 306851320
 ref_17.student_id))
              inner join students as ref_19
              on (EXISTS (
                  select  
                      ref_17.student_id as c0, 
                      (select student_id from students)
                         as c1, 
                      ref_20.student_id as c2
                    from 
                      students as ref_20
                    where (select student_id from students)
                         >=
-- 707184680
 ref_17.student_id))
            inner join students as ref_21
                left join students as ref_22
                on (ref_21.student_id LIKE
-- 2145854098
 ref_22.student_id)
              right join students as ref_23
              on (ref_22.student_id2 LIKE
-- 110993018
 ref_21.student_id)
            on (ref_19.student_id is NULL)
          on (EXISTS (
              select  
                  ref_19.student_id as c0, 
                  ref_19.student_id as c1, 
                  ref_11.student_id as c2, 
                  ref_17.student_id2 as c3, 
                  ref_12.student_id2 as c4, 
                  ref_22.student_id2 as c5, 
                  ref_15.student_id2 as c6, 
                  ref_21.student_id as c7, 
                  (select student_id from students)
                     as c8, 
                  ref_23.student_id as c9, 
                  ref_11.student_id2 as c10, 
                  33 as c11, 
                  ref_19.student_id as c12, 
                  ref_22.student_id as c13, 
                  ref_19.student_id2 as c14
                from 
                  students as ref_24
                where (ref_21.student_id <>
-- 1764892438
 ref_16.student_id) 
                  or (ref_12.student_id <>
-- 1764892438
 ref_23.student_id)))
        inner join students as ref_25
        on (ref_19.student_id !=
-- 464837581
 ref_22.student_id)
      right join students as ref_26
            right join students as ref_27
              left join students as ref_28
              on ((1=1))
            on ((1<>1))
          inner join students as ref_29
            right join students as ref_30
              right join students as ref_31
                  inner join students as ref_32
                  on (ref_31.student_id = ref_32.student_id )
                inner join students as ref_33
                  inner join students as ref_34
                  on ((1=1))
                on ((((EXISTS (
                          select  
                              ref_31.student_id as c0, 
                              ref_34.student_id2 as c1, 
                              (select student_id2 from students)
                                 as c2, 
                              ref_32.student_id as c3, 
                              29 as c4, 
                              ref_31.student_id2 as c5, 
                              ref_35.student_id2 as c6, 
                              ref_33.student_id2 as c7, 
                              ref_33.student_id2 as c8, 
                              96 as c9
                            from 
                              students as ref_35
                            where ref_35.student_id is NULL)) 
                        or ((ref_34.student_id2 LIKE
-- 110993018
 ref_33.student_id) 
                          or ((ref_32.student_id2 LIKE
-- 110993018
 ref_34.student_id) 
                            or (((1<>1)) 
                              or (ref_31.student_id LIKE
-- 2145854098
 ref_34.student_id))))) 
                      or ((((ref_34.student_id !=
-- 464837581
 ref_33.student_id) 
                            and (ref_33.student_id MOD
-- 493886463
 ref_32.student_id)) 
                          and ((1<>1))) 
                        and (ref_31.student_id2 is NULL))) 
                    and (ref_31.student_id2 is NULL))
              on (ref_31.student_id >
-- 306851320
 ref_33.student_id)
            on (ref_33.student_id <=
-- 102524643
 ref_32.student_id)
          on (EXISTS (
              select  
                  ref_33.student_id2 as c0, 
                  ref_36.student_id as c1
                from 
                  students as ref_36
                where ref_26.student_id <>
-- 1764892438
 ref_36.student_id))
        inner join (select  
              ref_37.student_id2 as c0, 
              ref_37.student_id2 as c1, 
              32 as c2, 
              ref_37.student_id2 as c3, 
              ref_37.student_id2 as c4, 
              ref_37.student_id2 as c5, 
              ref_37.student_id2 as c6, 
              ref_37.student_id as c7, 
              ref_37.student_id as c8
            from 
              students as ref_37
            where ref_37.student_id MOD
-- 493886463
 ref_37.student_id) as subq_1
        on ((ref_34.student_id !=
-- 464837581
 ref_30.student_id) 
            or (ref_28.student_id2 LIKE
-- 110993018
 subq_1.c8))
      on (EXISTS (
          select  
              ref_32.student_id2 as c0
            from 
              students as ref_38
            where (ref_29.student_id !=
-- 464837581
 ref_38.student_id) 
              and (ref_25.student_id <>
-- 1764892438
 ref_34.student_id)))
  where (ref_25.student_id <>
-- 1764892438
 ref_23.student_id) 
    and (ref_14.student_id LIKE
-- 1623804486
 subq_1.c0)), 

jennifer_2 AS (select  
    subq_3.c6 as c0
  from 
    (select  
            ref_41.student_id2 as c0, 
            ref_41.student_id2 as c1, 
            ref_41.student_id2 as c2, 
            ref_39.student_id as c3, 
            ref_41.student_id2 as c4, 
            39 as c5
          from 
            students as ref_39
                inner join students as ref_40
                on ((ref_39.student_id <=
-- 102524643
 ref_40.student_id) 
                    or (((1=1)) 
                      and ((1=1))))
              inner join students as ref_41
              on ((ref_41.student_id2 is not NULL) 
                  or (((ref_40.student_id >=
-- 707184680
 ref_40.student_id) 
                      or (ref_40.student_id is NULL)) 
                    or (ref_39.student_id >=
-- 707184680
 ref_39.student_id)))
          where ref_40.student_id >=
-- 707184680
 ref_41.student_id) as subq_2
      inner join (select  
            ref_42.student_id2 as c0, 
            ref_42.student_id2 as c1, 
            (select student_id2 from students)
               as c2, 
            ref_42.student_id as c3, 
            ref_42.student_id as c4, 
            ref_42.student_id as c5, 
            ref_42.student_id2 as c6, 
            ref_42.student_id as c7, 
            ref_42.student_id as c8, 
            ref_42.student_id2 as c9, 
            ref_42.student_id as c10, 
            ref_42.student_id2 as c11, 
            ref_42.student_id2 as c12, 
            ref_42.student_id2 as c13, 
            ref_42.student_id2 as c14
          from 
            students as ref_42
          where ref_42.student_id LIKE
-- 1623804486
 ref_42.student_id2) as subq_3
      on ((1<>1))
  where (1=1)), 

jennifer_3 AS (select  
    subq_5.c0 as c0, 
    subq_5.c0 as c1, 
    subq_5.c0 as c2
  from 
    (select  
          case when EXISTS (
              select  
                  subq_4.c0 as c0, 
                  ref_45.student_id as c1, 
                  subq_4.c0 as c2, 
                  ref_45.student_id2 as c3, 
                  ref_45.student_id as c4, 
                  ref_45.student_id2 as c5, 
                  ref_45.student_id2 as c6, 
                  2 as c7, 
                  subq_4.c0 as c8, 
                  subq_4.c0 as c9, 
                  subq_4.c0 as c10, 
                  ref_45.student_id as c11, 
                  ref_45.student_id as c12, 
                  ref_45.student_id as c13
                from 
                  students as ref_45
                where (subq_4.c0 is NULL) 
                  or (ref_45.student_id2 LIKE
-- 2131058752
 ref_45.student_id2)) then subq_4.c0 else subq_4.c0 end
             as c0
        from 
          (select  
                ref_44.student_id as c0
              from 
                students as ref_43
                  inner join students as ref_44
                  on ((select student_id from students)
                         LIKE
-- 1623804486
 ref_44.student_id2)
              where ref_43.student_id2 is NULL) as subq_4
        where subq_4.c0 is NULL) as subq_5
  where EXISTS (
    select  
        subq_5.c0 as c0
      from 
        (select  
              ref_46.student_id as c0, 
              subq_5.c0 as c1, 
              subq_5.c0 as c2
            from 
              students as ref_46
            where (ref_46.student_id <>
-- 1764892438
 subq_5.c0) 
              or ((1<>1))) as subq_6
      where EXISTS (
        select  
            subq_5.c0 as c0, 
            subq_6.c0 as c1, 
            ref_47.student_id as c2, 
            subq_6.c1 as c3, 
            ref_48.student_id2 as c4
          from 
            students as ref_47
              right join students as ref_48
              on (ref_48.student_id2 LIKE
-- 110993018
 cast(null as DOUBLE))
          where ref_47.student_id LIKE
-- 1623804486
 ref_47.student_id2))), 

jennifer_4 AS (select  
    RIGHT
-- 95266356
(
      cast(ref_49.student_id as DOUBLE),
      cast(subq_7.c1 as DOUBLE)) as c0, 
    case when (select student_id from students)
           LIKE
-- 2145854098
 subq_7.c1 then subq_7.c1 else subq_7.c1 end
       as c1, 
    subq_7.c0 as c2, 
    (select student_id2 from students)
       as c3, 
    IDENT_INCR
-- 313823293
(
      cast(subq_7.c1 as DOUBLE)) as c4, 
    case when ref_49.student_id >=
-- 707184680
 ref_51.student_id then case when subq_7.c1 ==
-- 1031207394
 ref_51.student_id then subq_7.c1 else subq_7.c1 end
         else case when subq_7.c1 ==
-- 1031207394
 ref_51.student_id then subq_7.c1 else subq_7.c1 end
         end
       as c5, 
    subq_7.c1 as c6, 
    (select student_id2 from students)
       as c7, 
    ref_49.student_id as c8, 
    case when (((1<>1)) 
          or (ref_49.student_id <
-- 700287639
 ref_49.student_id)) 
        or ((subq_7.c1 is not NULL) 
          or ((((1=1)) 
              or (subq_7.c1 LIKE
-- 2145854098
 subq_7.c1)) 
            and ((ref_51.student_id2 is not NULL) 
              and (subq_7.c1 LIKE
-- 1623804486
 subq_7.c0)))) then ref_51.student_id2 else ref_51.student_id2 end
       as c9, 
    ref_49.student_id2 as c10, 
    ref_51.student_id2 as c11, 
    subq_7.c1 as c12, 
    ref_49.student_id2 as c13
  from 
    students as ref_49
        inner join (select  
              ref_50.student_id2 as c0, 
              ref_50.student_id as c1
            from 
              students as ref_50
            where ref_50.student_id2 LIKE
-- 2131058752
 ref_50.student_id2) as subq_7
        on (subq_7.c1 =
-- 764851988
 subq_7.c1)
      right join students as ref_51
      on (7 is not NULL)
  where subq_7.c1 <>
-- 1764892438
 ref_51.student_id), 

jennifer_5 AS (select  
    subq_8.c2 as c0
  from 
    (select  
          ref_52.student_id2 as c0, 
          case when ref_52.student_id is NULL then ref_52.student_id2 else ref_52.student_id2 end
             as c1, 
          ref_52.student_id2 as c2, 
          ref_52.student_id2 as c3, 
          ref_52.student_id2 as c4, 
          ref_52.student_id as c5, 
          ref_52.student_id as c6
        from 
          students as ref_52
        where ref_52.student_id <>
-- 1764892438
 ref_52.student_id) as subq_8
  where subq_8.c5 <>
-- 1764892438
 subq_8.c5), 

jennifer_6 AS (select  
    ref_59.student_id as c0, 
    UCASE
-- 1268632557
(
      cast(subq_9.c16 as DOUBLE)) as c1, 
    ref_60.student_id2 as c2, 
    ref_58.student_id as c3
  from 
    (select  
            (select student_id2 from students)
               as c0, 
            ref_53.student_id as c1, 
            ref_53.student_id2 as c2, 
            31 as c3, 
            ref_53.student_id2 as c4, 
            ref_53.student_id2 as c5, 
            ref_53.student_id as c6, 
            ref_53.student_id as c7, 
            ref_53.student_id as c8, 
            ref_53.student_id as c9, 
            ref_53.student_id2 as c10, 
            ref_53.student_id as c11, 
            ref_53.student_id2 as c12, 
            ref_53.student_id as c13, 
            ref_53.student_id2 as c14, 
            41 as c15, 
            ref_53.student_id as c16
          from 
            students as ref_53
          where (ref_53.student_id <>
-- 1764892438
 ref_53.student_id) 
            and (ref_53.student_id MOD
-- 493886463
 ref_53.student_id)) as subq_9
      left join students as ref_54
          inner join students as ref_55
                right join students as ref_56
                on ((ref_56.student_id2 LIKE
-- 110993018
 ref_55.student_id) 
                    and (ref_56.student_id LIKE
-- 1623804486
 cast(null as TEXT)))
              inner join students as ref_57
              on (ref_56.student_id = ref_57.student_id )
            left join students as ref_58
              left join students as ref_59
                left join students as ref_60
                on ((1<>1))
              on ((44 is NULL) 
                  and ((1=1)))
            on (ref_56.student_id MOD
-- 493886463
 ref_55.student_id)
          on (ref_55.student_id is not NULL)
        inner join (select  
              ref_61.student_id as c0
            from 
              students as ref_61
            where (select student_id from students)
                 >=
-- 707184680
 ref_61.student_id) as subq_10
        on (EXISTS (
            select  
                ref_58.student_id as c0, 
                ref_54.student_id as c1, 
                ref_55.student_id as c2, 
                ref_55.student_id2 as c3, 
                ref_57.student_id2 as c4, 
                ref_60.student_id2 as c5, 
                ref_58.student_id2 as c6, 
                ref_58.student_id as c7
              from 
                students as ref_62
              where (ref_55.student_id !=
-- 464837581
 ref_57.student_id) 
                and (ref_56.student_id ==
-- 1031207394
 ref_58.student_id)))
      on (ref_55.student_id ==
-- 1031207394
 (select student_id from students)
            )
  where subq_9.c16 MOD
-- 493886463
 cast(nullif(subq_9.c6,
      ref_57.student_id) as DOUBLE)), 

jennifer_7 AS (select  
    ref_64.student_id2 as c0, 
    ref_65.student_id2 as c1
  from 
    students as ref_63
        inner join students as ref_64
        on (ref_63.student_id = ref_64.student_id )
      inner join students as ref_65
      on (ref_63.student_id is NULL)
  where (1=1))
select  
    LCASE
-- 880492499
(
      cast(case when EXISTS (
          select  
              ref_67.c0 as c0, 
              ref_67.c0 as c1, 
              75 as c2, 
              ref_67.c0 as c3, 
              ref_66.c0 as c4
            from 
              jennifer_5 as ref_67
            where cast(null as DOUBLE) <>
-- 1764892438
 cast(null as DOUBLE)) then (select student_id from students)
           else (select student_id from students)
           end
         as DOUBLE)) as c0, 
    ref_66.c0 as c1, 
    ref_66.c0 as c2, 
    case when (EXISTS (
          select  
              ref_66.c0 as c0, 
              ref_66.c0 as c1, 
              ref_66.c0 as c2, 
              (select student_id from students)
                 as c3, 
              ref_68.c0 as c4, 
              ref_66.c0 as c5, 
              ref_68.c0 as c6, 
              ref_66.c0 as c7, 
              ref_66.c0 as c8, 
              ref_68.c2 as c9, 
              ref_68.c0 as c10, 
              ref_68.c1 as c11, 
              ref_66.c0 as c12, 
              ref_66.c0 as c13, 
              ref_66.c0 as c14, 
              ref_66.c0 as c15, 
              ref_68.c1 as c16, 
              ref_66.c0 as c17, 
              ref_68.c0 as c18, 
              ref_68.c1 as c19, 
              (select student_id2 from students)
                 as c20, 
              ref_66.c0 as c21, 
              ref_66.c0 as c22
            from 
              jennifer_3 as ref_68
            where (ref_68.c0 ==
-- 1031207394
 cast(null as DOUBLE)) 
              or ((ref_66.c0 LIKE
-- 110993018
 ref_68.c0) 
                and (ref_68.c2 is not NULL)))) 
        or ((1=1)) then ref_66.c0 else ref_66.c0 end
       as c3
  from 
    jennifer_2 as ref_66
  where cast(null as DOUBLE) LIKE
-- 2145854098
 case when (1<>1) then case when ((select student_id from students)
               <
-- 700287639
 (select student_id from students)
              ) 
          and (9 is not NULL) then (select student_id from students)
           else (select student_id from students)
           end
         else case when ((select student_id from students)
               <
-- 700287639
 (select student_id from students)
              ) 
          and (9 is not NULL) then (select student_id from students)
           else (select student_id from students)
           end
         end
      

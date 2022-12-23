WITH 
jennifer_0 AS (select  
    ref_2.student_id2 as c0, 
    ref_8.student_id2 as c1, 
    ref_8.student_id as c2, 
    ref_9.student_id2 as c3, 
    78 as c4, 
    ref_0.student_id4 as c5, 
    (select student_id4 from students3)
       as c6, 
    LOWER
-- 434248626
(
      cast((select student_id4 from students3)
         as INT)) as c7, 
    subq_0.c1 as c8, 
    ref_8.student_id3 as c9, 
    ref_7.student_id4 as c10, 
    ref_9.student_id3 as c11, 
    ref_6.student_id3 as c12, 
    LPAD
-- 201305624
(
      cast(ref_0.xxxxxxxx as TEXT),
      cast((select student_id4 from students3)
         as INT)) as c13, 
    ref_7.xxxxxxxx as c14
  from 
    students3 as ref_0
        right join students as ref_1
            inner join students as ref_2
            on (ref_1.student_id3 LIKE
-- 783368690
 ref_1.student_id2)
          inner join students3 as ref_3
          on (ref_1.student_id3 >=
-- 1350490027
 ref_2.student_id)
        on (ref_1.student_id <>
-- 1649760492
 ref_0.student_id4)
      right join (select  
              ref_5.xxxxxxxx as c0, 
              ref_4.student_id4 as c1, 
              ref_4.student_id4 as c2, 
              (select student_id2 from students)
                 as c3
            from 
              students3 as ref_4
                left join students3 as ref_5
                on ((ref_4.student_id4 LIKE
-- 1102520059
 ref_5.xxxxxxxx) 
                    or (ref_5.student_id4 ==
-- 1189641421
 ref_4.student_id4))
            where (1<>1)) as subq_0
        right join students as ref_6
          left join students3 as ref_7
              left join students as ref_8
              on (ref_8.student_id3 <
-- 424238335
 ref_8.student_id3)
            inner join students as ref_9
            on (ref_7.xxxxxxxx LIKE
-- 2044897763
 ref_9.student_id)
          on (ref_6.student_id2 = ref_7.student_id4 )
        on ((ref_7.xxxxxxxx LIKE
-- 2044897763
 ref_6.student_id) 
            and ((ref_6.student_id2 <
-- 424238335
 ref_6.student_id) 
              and (subq_0.c3 is not NULL)))
      on (ref_0.xxxxxxxx LIKE
-- 1967513926
 ref_7.xxxxxxxx)
  where (1=1)), 

jennifer_1 AS (select  
    case when (select xxxxxxxx from students3)
           LIKE
-- 2044897763
 subq_1.c1 then cast(nullif(SEC_TO_TIME
-- 677870460
(
          cast(subq_1.c1 as INT)),
        subq_1.c2) as INT) else cast(nullif(SEC_TO_TIME
-- 677870460
(
          cast(subq_1.c1 as INT)),
        subq_1.c2) as INT) end
       as c0, 
    subq_1.c0 as c1, 
    subq_1.c2 as c2, 
    subq_1.c0 as c3
  from 
    (select  
          ref_11.student_id4 as c0, 
          ref_11.student_id4 as c1, 
          ref_10.student_id as c2
        from 
          students as ref_10
            left join students3 as ref_11
            on ((select student_id from students)
                   ==
-- 1189641421
 ref_10.student_id3)
        where ref_10.student_id2 <>
-- 1649760492
 ref_10.student_id2) as subq_1
  where subq_1.c1 is NULL), 

jennifer_2 AS (select  
    IFNULL
-- 1244316437
(
      cast(subq_2.c7 as INT),
      cast(cast(null as TEXT) as TEXT)) as c0, 
    subq_2.c2 as c1, 
    subq_2.c12 as c2, 
    subq_2.c0 as c3, 
    subq_2.c6 as c4, 
    subq_2.c7 as c5, 
    subq_2.c10 as c6, 
    subq_2.c3 as c7
  from 
    (select  
          (select student_id3 from students)
             as c0, 
          ref_12.student_id2 as c1, 
          ref_13.student_id2 as c2, 
          ref_12.student_id2 as c3, 
          ref_12.student_id as c4, 
          ref_13.student_id as c5, 
          ref_13.student_id as c6, 
          ref_12.student_id3 as c7, 
          ref_13.student_id2 as c8, 
          ref_13.student_id as c9, 
          ref_12.student_id3 as c10, 
          ref_12.student_id2 as c11, 
          ref_13.student_id2 as c12
        from 
          students as ref_12
            inner join students as ref_13
            on ((select student_id from students)
                   !=
-- 1804289383
 ref_12.student_id3)
        where (ref_12.student_id <=
-- 719885386
 ref_12.student_id2) 
          or ((((1<>1)) 
              or (ref_12.student_id LIKE
-- 783368690
 ref_12.student_id3)) 
            or ((ref_12.student_id3 is NULL) 
              or (((1=1)) 
                or (cast(null as TEXT) LIKE
-- 2044897763
 ref_12.student_id3))))) as subq_2
  where subq_2.c8 >=
-- 1350490027
 subq_2.c0), 

jennifer_3 AS (select  
    ref_14.student_id4 as c0, 
    ref_14.student_id4 as c1, 
    ref_14.xxxxxxxx as c2, 
    subq_3.c8 as c3, 
    subq_3.c8 as c4
  from 
    students3 as ref_14
      right join (select  
            ref_15.xxxxxxxx as c0, 
            ref_15.student_id4 as c1, 
            ref_15.xxxxxxxx as c2, 
            ref_15.student_id4 as c3, 
            ref_15.xxxxxxxx as c4, 
            ref_15.xxxxxxxx as c5, 
            ref_15.xxxxxxxx as c6, 
            ref_15.xxxxxxxx as c7, 
            ref_15.student_id4 as c8, 
            ref_15.xxxxxxxx as c9, 
            ref_15.xxxxxxxx as c10, 
            ref_15.student_id4 as c11, 
            ref_15.xxxxxxxx as c12, 
            ref_15.xxxxxxxx as c13, 
            ref_15.student_id4 as c14, 
            ref_15.student_id4 as c15, 
            ref_15.xxxxxxxx as c16, 
            ref_15.xxxxxxxx as c17, 
            ref_15.student_id4 as c18
          from 
            students3 as ref_15
          where ref_15.xxxxxxxx is NULL) as subq_3
      on (ref_14.student_id4 is not NULL)
  where (case when subq_3.c15 <
-- 424238335
 subq_3.c3 then subq_3.c14 else subq_3.c14 end
         ==
-- 1189641421
 subq_3.c8) 
    or ((1<>1))), 

jennifer_4 AS (select  
    subq_5.c0 as c0, 
    subq_5.c1 as c1, 
    subq_5.c0 as c2, 
    subq_5.c0 as c3, 
    subq_5.c1 as c4, 
    subq_5.c0 as c5, 
    case when ((subq_5.c1 !=
-- 1804289383
 subq_5.c1) 
          and (((subq_5.c0 >
-- 1025202362
 subq_5.c1) 
              or (((1=1)) 
                and (((subq_5.c1 LIKE
-- 783368690
 subq_5.c1) 
                    and ((select student_id from students)
                         <=
-- 719885386
 subq_5.c1)) 
                  or (subq_5.c0 is NULL)))) 
            or (subq_5.c0 >
-- 1025202362
 subq_5.c1))) 
        or (subq_5.c1 LIKE
-- 783368690
 subq_5.c1) then subq_5.c1 else subq_5.c1 end
       as c6, 
    subq_5.c0 as c7, 
    subq_5.c1 as c8, 
    subq_5.c1 as c9
  from 
    (select  
          subq_4.c2 as c0, 
          subq_4.c2 as c1
        from 
          (select  
                ref_17.student_id as c0, 
                ref_17.student_id2 as c1, 
                ref_17.student_id3 as c2
              from 
                students3 as ref_16
                  left join students as ref_17
                  on ((1=1))
              where ref_17.student_id MOD
-- 1365180540
 ref_16.student_id4) as subq_4
        where subq_4.c0 MOD
-- 1365180540
 subq_4.c1) as subq_5
  where ((subq_5.c1 LIKE
-- 783368690
 subq_5.c1) 
      or (subq_5.c0 is NULL)) 
    or ((select xxxxxxxx from students3)
         LIKE
-- 2044897763
 subq_5.c0)), 

jennifer_5 AS (select  
    subq_7.c3 as c0
  from 
    (select  
            ref_18.student_id as c0
          from 
            students as ref_18
          where ref_18.student_id2 >
-- 1025202362
 ref_18.student_id3) as subq_6
      right join students3 as ref_19
            left join students as ref_20
            on (ref_19.student_id4 is NULL)
          inner join students as ref_21
          on (ref_19.student_id4 = ref_21.student_id )
        inner join (select  
              ref_22.student_id3 as c0, 
              35 as c1, 
              ref_22.student_id3 as c2, 
              ref_22.student_id2 as c3, 
              ref_22.student_id3 as c4
            from 
              students as ref_22
            where (select student_id from students)
                 <>
-- 1649760492
 ref_22.student_id) as subq_7
        on (ref_20.student_id LIKE
-- 1102520059
 ref_19.xxxxxxxx)
      on (subq_6.c0 = ref_21.student_id )
  where subq_7.c2 <
-- 424238335
 ref_20.student_id), 

jennifer_6 AS (select  
    subq_8.c7 as c0, 
    subq_8.c9 as c1, 
    subq_8.c1 as c2, 
    subq_8.c5 as c3, 
    subq_8.c6 as c4, 
    subq_8.c2 as c5, 
    subq_8.c8 as c6, 
    subq_8.c2 as c7, 
    SUBSTRING
-- 1219407971
(
      cast(subq_8.c5 as TEXT),
      cast(subq_8.c4 as INT)) as c8, 
    case when (select student_id from students)
           <=
-- 719885386
 subq_8.c6 then (select student_id4 from students3)
         else (select student_id4 from students3)
         end
       as c9, 
    subq_8.c4 as c10, 
    subq_8.c7 as c11, 
    (select student_id3 from students)
       as c12, 
    case when cast(null as TEXT) LIKE
-- 1967513926
 subq_8.c5 then subq_8.c3 else subq_8.c3 end
       as c13, 
    subq_8.c8 as c14, 
    subq_8.c0 as c15, 
    81 as c16, 
    subq_8.c3 as c17, 
    case when ((1=1)) 
        or ((subq_8.c9 is NULL) 
          or (subq_8.c10 is not NULL)) then subq_8.c4 else subq_8.c4 end
       as c18, 
    subq_8.c2 as c19, 
    subq_8.c8 as c20, 
    subq_8.c1 as c21, 
    subq_8.c8 as c22, 
    subq_8.c10 as c23, 
    subq_8.c5 as c24, 
    subq_8.c7 as c25, 
    subq_8.c5 as c26
  from 
    (select  
          ref_23.student_id4 as c0, 
          ref_23.student_id4 as c1, 
          ref_23.student_id4 as c2, 
          ref_23.xxxxxxxx as c3, 
          ref_23.student_id4 as c4, 
          ref_23.xxxxxxxx as c5, 
          ref_23.student_id4 as c6, 
          ref_23.student_id4 as c7, 
          (select student_id4 from students3)
             as c8, 
          ref_23.xxxxxxxx as c9, 
          ref_23.student_id4 as c10
        from 
          students3 as ref_23
        where (1=1)) as subq_8
  where EXISTS (
    select  
        subq_8.c2 as c0, 
        subq_8.c2 as c1
      from 
        students as ref_24
      where (EXISTS (
          select  
              ref_25.student_id as c0, 
              subq_8.c3 as c1, 
              ref_25.student_id as c2
            from 
              students as ref_25
            where (1=1))) 
        and (subq_8.c7 MOD
-- 1365180540
 subq_8.c1))), 

jennifer_7 AS (select  
    ref_33.student_id4 as c0, 
    ref_37.student_id as c1, 
    ref_38.xxxxxxxx as c2, 
    ref_37.student_id2 as c3, 
    ref_37.student_id3 as c4
  from 
    (select  
            ref_27.student_id4 as c0, 
            ref_27.xxxxxxxx as c1, 
            ref_27.xxxxxxxx as c2
          from 
            students3 as ref_26
              right join students3 as ref_27
              on (EXISTS (
                  select  
                      ref_27.xxxxxxxx as c0, 
                      (select student_id4 from students3)
                         as c1, 
                      ref_27.student_id4 as c2, 
                      ref_26.student_id4 as c3, 
                      (select xxxxxxxx from students3)
                         as c4, 
                      ref_28.student_id2 as c5, 
                      ref_27.student_id4 as c6, 
                      ref_26.xxxxxxxx as c7, 
                      ref_27.xxxxxxxx as c8, 
                      ref_26.xxxxxxxx as c9, 
                      ref_27.student_id4 as c10
                    from 
                      students as ref_28
                    where ref_28.student_id3 LIKE
-- 1102520059
 ref_26.xxxxxxxx))
          where ref_27.xxxxxxxx LIKE
-- 1967513926
 ref_26.xxxxxxxx) as subq_9
      inner join (select  
              (select student_id3 from students)
                 as c0, 
              ref_30.xxxxxxxx as c1
            from 
              students3 as ref_29
                left join students3 as ref_30
                  left join students3 as ref_31
                  on (ref_30.student_id4 LIKE
-- 1102520059
 ref_31.xxxxxxxx)
                on (EXISTS (
                    select  
                        ref_29.xxxxxxxx as c0, 
                        ref_29.student_id4 as c1, 
                        ref_30.student_id4 as c2, 
                        ref_29.xxxxxxxx as c3
                      from 
                        students as ref_32
                      where ref_29.student_id4 >=
-- 1350490027
 ref_32.student_id3))
            where ref_30.student_id4 >=
-- 1350490027
 ref_29.student_id4) as subq_10
        inner join students3 as ref_33
            inner join students as ref_34
            on (ref_33.student_id4 = ref_34.student_id )
          inner join students as ref_35
              left join students3 as ref_36
                inner join students as ref_37
                  left join students3 as ref_38
                  on (ref_37.student_id2 LIKE
-- 1102520059
 ref_38.xxxxxxxx)
                on (ref_38.student_id4 =
-- 596516649
 ref_38.student_id4)
              on (EXISTS (
                  select distinct 
                      ref_39.student_id2 as c0, 
                      ref_39.student_id as c1
                    from 
                      students as ref_39
                    where ref_37.student_id <>
-- 1649760492
 ref_35.student_id))
            inner join students as ref_40
              inner join students3 as ref_41
              on ((select student_id from students)
                     =
-- 596516649
 ref_40.student_id)
            on (ref_35.student_id2 = ref_40.student_id )
          on ((1=1))
        on (ref_34.student_id3 ==
-- 1189641421
 ref_34.student_id2)
      on ((1<>1))
  where ref_35.student_id2 LIKE
-- 1102520059
 ref_36.xxxxxxxx)
select  
    14 as c0, 
    case when ref_44.c0 <=
-- 719885386
 (select student_id4 from students3)
           then 36 else 36 end
       as c1, 
    ref_56.c7 as c2, 
    ref_52.c8 as c3, 
    ref_45.c0 as c4, 
    ref_52.c3 as c5, 
    ref_50.student_id3 as c6, 
    ref_45.c0 as c7, 
    ref_52.c1 as c8, 
    cast(coalesce(ref_46.student_id4,
      71) as INT) as c9, 
    ref_44.c2 as c10, 
    cast(nullif(ref_51.c3,
      ref_48.c10) as INT) as c11, 
    ref_51.c2 as c12, 
    ref_45.c0 as c13, 
    case when ref_43.c7 LIKE
-- 1102520059
 CONCAT
-- 939819582
(
          cast(ref_52.c4 as INT),
          cast(case when (1<>1) then ref_51.c2 else ref_51.c2 end
             as INT)) then ref_45.c0 else ref_45.c0 end
       as c14, 
    ref_52.c0 as c15, 
    ref_50.student_id2 as c16, 
    ref_56.c5 as c17, 
    ref_55.c1 as c18, 
    cast(nullif(ref_56.c3,
      ref_52.c5) as INT) as c19, 
    ref_53.student_id2 as c20, 
    ref_49.c4 as c21
  from 
    jennifer_1 as ref_42
        inner join jennifer_6 as ref_43
          left join jennifer_3 as ref_44
            inner join jennifer_5 as ref_45
              inner join students3 as ref_46
              on ((3 !=
-- 1804289383
 ref_45.c0) 
                  or (ref_46.student_id4 <>
-- 1649760492
 (select student_id from students)
                      ))
            on (ref_46.xxxxxxxx LIKE
-- 1967513926
 ref_44.c2)
          on (ref_43.c18 <
-- 424238335
 ref_44.c0)
        on ((ref_43.c25 ==
-- 1189641421
 ref_46.student_id4) 
            or (ref_43.c16 MOD
-- 1365180540
 ref_43.c19))
      right join students as ref_47
                inner join jennifer_0 as ref_48
                on (ref_48.c14 LIKE
-- 2044897763
 ref_48.c11)
              inner join jennifer_7 as ref_49
              on ((ref_48.c0 >=
-- 1350490027
 ref_48.c3) 
                  and ((ref_49.c2 LIKE
-- 2044897763
 ref_47.student_id2) 
                    or (((ref_48.c9 LIKE
-- 1102520059
 ref_48.c14) 
                        and ((select student_id3 from students)
                             is NULL)) 
                      or (ref_48.c11 MOD
-- 1365180540
 ref_49.c4))))
            inner join students as ref_50
            on (ref_48.c1 is NULL)
          left join jennifer_1 as ref_51
                inner join jennifer_4 as ref_52
                  left join students as ref_53
                  on (ref_52.c6 = ref_53.student_id )
                on ((ref_52.c7 <=
-- 719885386
 ref_52.c2) 
                    and ((ref_52.c5 is NULL) 
                      or (EXISTS (
                        select  
                            ref_54.student_id as c0
                          from 
                            students as ref_54
                          where (ref_53.student_id2 is NULL) 
                            and (ref_52.c4 is NULL)))))
              inner join jennifer_1 as ref_55
              on (ref_53.student_id is not NULL)
            left join jennifer_4 as ref_56
            on (ref_53.student_id2 !=
-- 1804289383
 ref_56.c9)
          on (ref_48.c14 LIKE
-- 2044897763
 ref_56.c3)
        left join (select  
              ref_57.c11 as c0, 
              ref_57.c5 as c1
            from 
              jennifer_0 as ref_57
            where ref_57.c14 LIKE
-- 2044897763
 ref_57.c10) as subq_11
        on (ref_48.c11 = subq_11.c0 )
      on (ref_45.c0 = subq_11.c0 )
  where EXISTS (
    select  
        ref_52.c5 as c0, 
        ref_52.c8 as c1, 
        ref_44.c4 as c2, 
        subq_11.c1 as c3, 
        ref_45.c0 as c4, 
        ref_42.c2 as c5, 
        ref_59.c0 as c6, 
        ref_45.c0 as c7
      from 
        jennifer_4 as ref_58
          left join jennifer_5 as ref_59
          on (ref_58.c0 = ref_59.c0 )
      where ref_43.c3 LIKE
-- 1967513926
 ref_48.c14)

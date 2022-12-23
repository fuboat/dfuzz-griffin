WITH 
jennifer_0 AS (select  
    (select xxxxxxxx from students3)
       as c0, 
    ref_2.student_id3 as c1, 
    ref_8.student_id4 as c2
  from 
    students3 as ref_0
        right join students3 as ref_1
                inner join students as ref_2
                on (ref_1.student_id4 = ref_2.student_id )
              inner join students3 as ref_3
              on ((ref_3.student_id4 MOD
-- 1365180540
 ref_3.student_id4) 
                  and ((cast(null as TEXT) LIKE
-- 1967513926
 cast(null as TEXT)) 
                    and (ref_1.student_id4 =
-- 596516649
 ref_2.student_id)))
            inner join students3 as ref_4
              inner join students3 as ref_5
              on ((select student_id from students)
                     =
-- 596516649
 ref_4.student_id4)
            on (ref_5.student_id4 >=
-- 1350490027
 ref_2.student_id)
          inner join students as ref_6
            inner join students as ref_7
                  inner join students3 as ref_8
                  on ((1<>1))
                right join students3 as ref_9
                on (ref_8.student_id4 = ref_9.student_id4 )
              right join students as ref_10
              on (ref_10.student_id2 >
-- 1025202362
 ref_7.student_id3)
            on (ref_6.student_id = ref_9.student_id4 )
          on (6 =
-- 596516649
 35)
        on (ref_0.student_id4 = ref_9.student_id4 )
      right join (select  
              ref_11.xxxxxxxx as c0, 
              ref_11.student_id4 as c1
            from 
              students3 as ref_11
            where ref_11.student_id4 =
-- 596516649
 ref_11.student_id4) as subq_0
        right join (select  
                ref_12.student_id2 as c0, 
                ref_12.student_id2 as c1, 
                ref_12.student_id2 as c2, 
                ref_12.student_id3 as c3, 
                ref_12.student_id3 as c4, 
                ref_12.student_id as c5
              from 
                students as ref_12
              where ((1<>1)) 
                or ((select xxxxxxxx from students3)
                     LIKE
-- 2044897763
 ref_12.student_id)) as subq_1
          inner join students as ref_13
            inner join students as ref_14
            on (ref_13.student_id3 <=
-- 719885386
 ref_13.student_id)
          on ((1<>1))
        on (ref_14.student_id is NULL)
      on (ref_1.student_id4 is NULL)
  where ref_10.student_id <=
-- 719885386
 ref_14.student_id2), 

jennifer_1 AS (select  
    subq_2.c6 as c0, 
    subq_2.c2 as c1, 
    subq_2.c7 as c2
  from 
    (select  
          ref_15.xxxxxxxx as c0, 
          (select student_id from students)
             as c1, 
          (select student_id from students)
             as c2, 
          ref_15.xxxxxxxx as c3, 
          ref_15.student_id4 as c4, 
          ref_15.xxxxxxxx as c5, 
          ref_15.xxxxxxxx as c6, 
          ref_15.xxxxxxxx as c7
        from 
          students3 as ref_15
        where (ref_15.student_id4 is not NULL) 
          or (ref_15.xxxxxxxx LIKE
-- 1967513926
 (select xxxxxxxx from students3)
              )) as subq_2
  where subq_2.c3 is not NULL), 

jennifer_2 AS (select  
    ref_18.student_id3 as c0, 
    subq_3.c0 as c1, 
    ref_23.xxxxxxxx as c2, 
    ref_26.student_id4 as c3
  from 
    students3 as ref_16
            right join students3 as ref_17
            on ((1=1))
          inner join students as ref_18
          on ((1=1))
        inner join students as ref_19
            inner join students as ref_20
                inner join students as ref_21
                on (80 <
-- 424238335
 ref_21.student_id)
              right join students3 as ref_22
                left join students3 as ref_23
                on (((ref_23.student_id4 >=
-- 1350490027
 ref_23.student_id4) 
                      or ((1<>1))) 
                    or (((1<>1)) 
                      or (ref_23.student_id4 <=
-- 719885386
 ref_22.student_id4)))
              on ((1=1))
            on (EXISTS (
                select  
                    ref_23.xxxxxxxx as c0, 
                    ref_20.student_id3 as c1, 
                    ref_21.student_id as c2, 
                    ref_23.xxxxxxxx as c3
                  from 
                    students as ref_24
                  where (1<>1)))
          inner join (select  
                ref_25.student_id3 as c0, 
                ref_25.student_id3 as c1, 
                ref_25.student_id3 as c2, 
                ref_25.student_id as c3, 
                ref_25.student_id2 as c4, 
                ref_25.student_id as c5, 
                48 as c6, 
                68 as c7, 
                ref_25.student_id2 as c8, 
                ref_25.student_id as c9, 
                ref_25.student_id2 as c10, 
                (select student_id4 from students3)
                   as c11
              from 
                students as ref_25
              where ((ref_25.student_id <
-- 424238335
 ref_25.student_id3) 
                  and (((ref_25.student_id3 MOD
-- 1365180540
 (select student_id from students)
                          ) 
                      and ((ref_25.student_id =
-- 596516649
 ref_25.student_id2) 
                        or (ref_25.student_id2 MOD
-- 1365180540
 ref_25.student_id))) 
                    and (ref_25.student_id3 ==
-- 1189641421
 ref_25.student_id))) 
                and (((1<>1)) 
                  or (((((1=1)) 
                        and ((cast(null as TEXT) LIKE
-- 1967513926
 (select xxxxxxxx from students3)
                              ) 
                          and ((1<>1)))) 
                      and (ref_25.student_id =
-- 596516649
 ref_25.student_id)) 
                    or ((1<>1))))) as subq_3
          on (subq_3.c7 <>
-- 1649760492
 ref_21.student_id2)
        on (ref_16.student_id4 <
-- 424238335
 ref_18.student_id)
      left join students3 as ref_26
              right join students3 as ref_27
              on (ref_26.xxxxxxxx = ref_27.xxxxxxxx )
            right join students as ref_28
              left join students3 as ref_29
              on ((1=1))
            on (ref_28.student_id2 is NULL)
          inner join students3 as ref_30
            left join students as ref_31
            on ((1=1))
          on (ref_27.student_id4 is NULL)
        left join students3 as ref_32
        on ((EXISTS (
              select  
                  ref_32.student_id4 as c0, 
                  ref_33.xxxxxxxx as c1
                from 
                  students3 as ref_33
                where ref_30.xxxxxxxx LIKE
-- 2044897763
 ref_26.student_id4)) 
            or (ref_32.student_id4 LIKE
-- 1102520059
 cast(null as TEXT)))
      on (subq_3.c10 !=
-- 1804289383
 ref_21.student_id)
  where ref_27.student_id4 ==
-- 1189641421
 subq_3.c5), 

jennifer_3 AS (select  
    ref_34.xxxxxxxx as c0, 
    UNHEX
-- 2004504234
(
      cast(ref_34.xxxxxxxx as TEXT)) as c1, 
    ref_34.student_id4 as c2, 
    ref_34.student_id4 as c3, 
    ref_34.student_id4 as c4
  from 
    students3 as ref_34
  where (ref_34.student_id4 >
-- 1025202362
 ref_34.student_id4) 
    or (ref_34.student_id4 LIKE
-- 783368690
 33)), 

jennifer_4 AS (select  
    subq_4.c0 as c0
  from 
    (select  
            ref_35.student_id3 as c0, 
            ref_35.student_id as c1
          from 
            students as ref_35
          where (ref_35.student_id2 is NULL) 
            or ((ref_35.student_id2 LIKE
-- 1102520059
 cast(null as TEXT)) 
              and ((EXISTS (
                  select  
                      ref_36.xxxxxxxx as c0, 
                      ref_36.xxxxxxxx as c1, 
                      37 as c2, 
                      ref_35.student_id2 as c3, 
                      ref_35.student_id3 as c4, 
                      ref_36.xxxxxxxx as c5, 
                      ref_36.student_id4 as c6, 
                      ref_35.student_id as c7
                    from 
                      students3 as ref_36
                    where (1=1))) 
                or (ref_35.student_id3 LIKE
-- 1102520059
 (select xxxxxxxx from students3)
                    )))) as subq_4
      right join (select  
            ref_37.xxxxxxxx as c0, 
            ref_37.xxxxxxxx as c1, 
            ref_37.student_id4 as c2, 
            ref_37.student_id4 as c3, 
            ref_37.xxxxxxxx as c4
          from 
            students3 as ref_37
          where ((ref_37.student_id4 !=
-- 1804289383
 ref_37.student_id4) 
              or (ref_37.student_id4 >
-- 1025202362
 ref_37.student_id4)) 
            and ((1<>1))) as subq_5
      on (subq_4.c1 = subq_5.c2 )
  where subq_5.c3 LIKE
-- 783368690
 subq_4.c1), 

jennifer_5 AS (select  
    subq_6.c5 as c0, 
    subq_6.c0 as c1, 
    REGEXP_SUBSTR
-- 1896306640
(
      cast(subq_6.c4 as INT),
      cast(cast(coalesce(subq_6.c3,
        subq_6.c3) as TEXT) as TEXT)) as c2, 
    case when (select student_id from students)
           <
-- 424238335
 subq_6.c7 then subq_6.c1 else subq_6.c1 end
       as c3, 
    subq_6.c1 as c4
  from 
    (select  
          ref_39.student_id2 as c0, 
          ref_41.student_id2 as c1, 
          ref_38.student_id4 as c2, 
          (select xxxxxxxx from students3)
             as c3, 
          ref_41.student_id3 as c4, 
          ref_41.student_id as c5, 
          ref_41.student_id2 as c6, 
          ref_42.student_id4 as c7
        from 
          students3 as ref_38
              inner join students as ref_39
              on (ref_38.student_id4 = ref_39.student_id )
            inner join students as ref_40
              right join students as ref_41
                left join students3 as ref_42
                on ((ref_41.student_id2 >
-- 1025202362
 ref_42.student_id4) 
                    and ((ref_42.xxxxxxxx is NULL) 
                      and (ref_41.student_id3 ==
-- 1189641421
 ref_42.student_id4)))
              on (ref_42.xxxxxxxx LIKE
-- 1967513926
 ref_42.xxxxxxxx)
            on (ref_39.student_id3 is not NULL)
        where ((1<>1)) 
          or ((ref_40.student_id3 LIKE
-- 783368690
 ref_38.student_id4) 
            and (((1<>1)) 
              or (ref_39.student_id LIKE
-- 1102520059
 (select xxxxxxxx from students3)
                  )))) as subq_6
  where (subq_6.c1 <=
-- 719885386
 subq_6.c0) 
    or (subq_6.c6 LIKE
-- 783368690
 subq_6.c2)), 

jennifer_6 AS (select  
    subq_7.c1 as c0, 
    (select student_id4 from students3)
       as c1
  from 
    (select  
            ref_44.student_id as c0, 
            (select xxxxxxxx from students3)
               as c1, 
            ref_44.student_id as c2, 
            ref_43.student_id3 as c3
          from 
            students as ref_43
              left join students as ref_44
              on ((1<>1))
          where ref_44.student_id2 LIKE
-- 1102520059
 (select xxxxxxxx from students3)
              ) as subq_7
      inner join (select  
            ref_45.student_id3 as c0, 
            ref_45.student_id as c1, 
            ref_45.student_id2 as c2, 
            ref_45.student_id2 as c3, 
            ref_45.student_id3 as c4, 
            ref_45.student_id2 as c5, 
            ref_45.student_id as c6, 
            ref_45.student_id as c7, 
            4 as c8, 
            ref_45.student_id as c9
          from 
            students as ref_45
          where (ref_45.student_id2 is not NULL) 
            or ((ref_45.student_id3 LIKE
-- 783368690
 ref_45.student_id3) 
              or (((1=1)) 
                and ((select xxxxxxxx from students3)
                     LIKE
-- 1967513926
 (select xxxxxxxx from students3)
                    )))) as subq_8
      on (subq_8.c8 >
-- 1025202362
 subq_8.c9)
  where (1<>1)), 

jennifer_7 AS (select  
    subq_9.c0 as c0, 
    case when EXISTS (
        select  
            ref_49.student_id2 as c0, 
            subq_9.c0 as c1, 
            25 as c2
          from 
            students3 as ref_48
              inner join students as ref_49
              on (ref_48.student_id4 >=
-- 1350490027
 ref_49.student_id)
          where (EXISTS (
              select  
                  ref_48.xxxxxxxx as c0
                from 
                  students as ref_50
                where (select xxxxxxxx from students3)
                     is NULL)) 
            and (ref_49.student_id3 >
-- 1025202362
 ref_48.student_id4)) then subq_9.c1 else subq_9.c1 end
       as c1, 
    DEGREES
-- 894429689
(
      cast(subq_9.c1 as INT)) as c2, 
    subq_9.c0 as c3, 
    UPPER
-- 1276673168
(
      cast(subq_9.c1 as INT)) as c4, 
    subq_9.c1 as c5
  from 
    (select  
          ref_47.student_id2 as c0, 
          (select student_id from students)
             as c1
        from 
          students3 as ref_46
            right join students as ref_47
            on (ref_46.student_id4 = ref_47.student_id )
        where (1=1)) as subq_9
  where case when subq_9.c1 >=
-- 1350490027
 subq_9.c0 then subq_9.c1 else subq_9.c1 end
       >
-- 1025202362
 case when ((1<>1)) 
        or (subq_9.c1 is NULL) then subq_9.c0 else subq_9.c0 end
      )
select  
    ref_51.student_id3 as c0
  from 
    students as ref_51
  where EXISTS (
    select  
        ref_51.student_id as c0
      from 
        (select  
              ref_53.c0 as c0, 
              ref_53.c0 as c1, 
              ref_53.c1 as c2
            from 
              jennifer_4 as ref_52
                inner join jennifer_1 as ref_53
                on (ref_53.c1 >
-- 1025202362
 ref_51.student_id)
            where ref_51.student_id is NULL) as subq_10
      where EXISTS (
        select  
            ref_51.student_id2 as c0, 
            ref_51.student_id as c1, 
            ref_54.xxxxxxxx as c2
          from 
            students3 as ref_54
                inner join jennifer_7 as ref_55
                on ((1=1))
              left join jennifer_7 as ref_56
              on (ref_55.c2 >
-- 1025202362
 (select student_id4 from students3)
                    )
          where ref_56.c3 ==
-- 1189641421
 ref_55.c3))

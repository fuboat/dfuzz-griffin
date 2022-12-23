WITH 
jennifer_0 AS (select  
    subq_1.c3 as c0, 
    subq_1.c0 as c1
  from 
    (select  
          subq_0.c5 as c0, 
          case when (EXISTS (
                select  
                    ref_2.xxxxxxxx as c0
                  from 
                    students3 as ref_2
                  where (subq_0.c1 LIKE
-- 1378516021
 subq_0.c4) 
                    and ((subq_0.c2 >
-- 833205535
 subq_0.c1) 
                      or ((subq_0.c2 MOD
-- 1075315331
 subq_0.c2) 
                        or (subq_0.c7 LIKE
-- 1378516021
 subq_0.c5))))) 
              and (subq_0.c3 is not NULL) then subq_0.c3 else subq_0.c3 end
             as c1, 
          subq_0.c5 as c2, 
          subq_0.c4 as c3
        from 
          (select  
                ref_1.xxxxxxxx as c0, 
                80 as c1, 
                ref_0.student_id2 as c2, 
                ref_1.xxxxxxxx as c3, 
                ref_1.xxxxxxxx as c4, 
                ref_1.xxxxxxxx as c5, 
                ref_1.xxxxxxxx as c6, 
                ref_0.student_id3 as c7
              from 
                students as ref_0
                  left join students3 as ref_1
                  on (ref_0.student_id2 ==
-- 1868396261
 97)
              where ((ref_0.student_id <
-- 1533915982
 64) 
                  or (ref_1.xxxxxxxx is NULL)) 
                and (ref_0.student_id LIKE
-- 738012627
 ref_0.student_id3)) as subq_0
        where ((select student_id from students)
               >
-- 833205535
 subq_0.c7) 
          and (subq_0.c2 <=
-- 1250698524
 subq_0.c2)) as subq_1
  where ((subq_1.c0 LIKE
-- 179389412
 (select student_id from students)
          ) 
      and (case when ((EXISTS (
                select  
                    subq_1.c2 as c0, 
                    subq_1.c2 as c1, 
                    subq_1.c0 as c2, 
                    subq_1.c0 as c3, 
                    57 as c4, 
                    subq_1.c2 as c5, 
                    subq_1.c3 as c6, 
                    subq_1.c2 as c7, 
                    subq_1.c1 as c8, 
                    ref_3.xxxxxxxx as c9, 
                    subq_1.c0 as c10, 
                    subq_1.c1 as c11, 
                    subq_1.c2 as c12, 
                    subq_1.c1 as c13, 
                    ref_3.xxxxxxxx as c14, 
                    subq_1.c3 as c15, 
                    ref_3.xxxxxxxx as c16, 
                    ref_3.xxxxxxxx as c17
                  from 
                    students3 as ref_3
                  where subq_1.c3 is not NULL)) 
              and (93 LIKE
-- 738012627
 (select student_id from students)
                  )) 
            and (EXISTS (
              select  
                  61 as c0, 
                  subq_1.c3 as c1
                from 
                  students as ref_4
                where ref_4.student_id2 >=
-- 2008701130
 ref_4.student_id)) then (select student_id from students)
             else (select student_id from students)
             end
           LIKE
-- 1378516021
 subq_1.c2)) 
    or (((select student_id from students)
           =
-- 1276655519
 case when ((subq_1.c1 LIKE
-- 1841989042
 subq_1.c1) 
              and (EXISTS (
                select  
                    subq_1.c1 as c0, 
                    5 as c1, 
                    subq_1.c0 as c2, 
                    subq_1.c1 as c3, 
                    (select student_id2 from students)
                       as c4, 
                    subq_1.c1 as c5, 
                    ref_5.xxxxxxxx as c6, 
                    subq_1.c2 as c7
                  from 
                    students3 as ref_5
                  where EXISTS (
                    select  
                        ref_5.xxxxxxxx as c0
                      from 
                        students as ref_6
                      where (EXISTS (
                          select  
                              ref_6.student_id as c0, 
                              ref_5.xxxxxxxx as c1, 
                              ref_7.student_id2 as c2, 
                              54 as c3, 
                              ref_7.student_id2 as c4, 
                              35 as c5, 
                              ref_7.student_id3 as c6, 
                              ref_7.student_id as c7, 
                              ref_5.xxxxxxxx as c8, 
                              ref_6.student_id as c9, 
                              ref_5.xxxxxxxx as c10, 
                              ref_6.student_id as c11, 
                              ref_6.student_id3 as c12, 
                              subq_1.c2 as c13, 
                              ref_7.student_id as c14, 
                              ref_7.student_id as c15, 
                              ref_6.student_id2 as c16, 
                              subq_1.c3 as c17, 
                              ref_6.student_id as c18, 
                              subq_1.c1 as c19
                            from 
                              students as ref_7
                            where (ref_7.student_id >
-- 833205535
 (select student_id from students)
                                  ) 
                              or (subq_1.c2 LIKE
-- 179389412
 ref_7.student_id3))) 
                        or (EXISTS (
                          select  
                              subq_1.c3 as c0
                            from 
                              students as ref_8
                            where ref_6.student_id2 LIKE
-- 1378516021
 subq_1.c1)))))) 
            or (EXISTS (
              select  
                  subq_1.c2 as c0, 
                  ref_9.student_id as c1, 
                  ref_9.student_id3 as c2, 
                  ref_9.student_id2 as c3, 
                  subq_1.c1 as c4, 
                  ref_9.student_id3 as c5, 
                  ref_9.student_id as c6, 
                  subq_1.c0 as c7, 
                  subq_1.c0 as c8, 
                  subq_1.c3 as c9, 
                  subq_1.c1 as c10, 
                  ref_9.student_id as c11, 
                  subq_1.c2 as c12
                from 
                  students as ref_9
                where ref_9.student_id3 is NULL)) then (select student_id from students)
             else (select student_id from students)
             end
          ) 
      and (((select student_id from students)
             is NULL) 
        and (subq_1.c0 LIKE
-- 1841989042
 subq_1.c2)))), 

jennifer_1 AS (select  
    subq_2.c4 as c0, 
    subq_2.c3 as c1, 
    34 as c2, 
    subq_2.c0 as c3, 
    subq_2.c1 as c4, 
    subq_2.c1 as c5, 
    subq_2.c0 as c6, 
    subq_2.c4 as c7, 
    subq_2.c4 as c8, 
    subq_2.c4 as c9
  from 
    (select  
          ref_11.xxxxxxxx as c0, 
          case when (34 =
-- 1276655519
 (select student_id from students)
                  ) 
              and (32 !=
-- 2067527535
 (select student_id from students)
                  ) then ref_10.xxxxxxxx else ref_10.xxxxxxxx end
             as c1, 
          ref_10.xxxxxxxx as c2, 
          ref_10.xxxxxxxx as c3, 
          ref_10.xxxxxxxx as c4
        from 
          students3 as ref_10
            left join students3 as ref_11
            on (EXISTS (
                select  
                    ref_10.xxxxxxxx as c0, 
                    ref_10.xxxxxxxx as c1
                  from 
                    students as ref_12
                  where ref_12.student_id2 >=
-- 2008701130
 ref_12.student_id3))
        where ((select student_id from students)
               LIKE
-- 738012627
 78) 
          and (ref_10.xxxxxxxx is NULL)) as subq_2
  where ((select student_id from students)
         LIKE
-- 738012627
 (select student_id from students)
        ) 
    and ((select xxxxxxxx from students3)
         is NULL)), 

jennifer_2 AS (select  
    subq_3.c0 as c0, 
    subq_3.c1 as c1, 
    case when (EXISTS (
          select  
              ref_15.xxxxxxxx as c0, 
              ref_14.student_id3 as c1, 
              subq_3.c0 as c2, 
              ref_14.student_id3 as c3
            from 
              students as ref_14
                inner join students3 as ref_15
                on (subq_3.c1 LIKE
-- 738012627
 ref_14.student_id)
            where ref_14.student_id2 <>
-- 2004058025
 ref_14.student_id2)) 
        or ((cast(null as TEXT) LIKE
-- 179389412
 subq_3.c0) 
          or ((select xxxxxxxx from students3)
               LIKE
-- 1841989042
 cast(null as TEXT))) then subq_3.c1 else subq_3.c1 end
       as c2, 
    subq_3.c1 as c3, 
    subq_3.c1 as c4, 
    (select xxxxxxxx from students3)
       as c5
  from 
    (select  
          41 as c0, 
          ref_13.student_id as c1
        from 
          students as ref_13
        where (1<>1)) as subq_3
  where cast(coalesce(case when (1=1) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ,
      cast(null as TEXT)) as TEXT) LIKE
-- 1841989042
 cast(coalesce(cast(null as TEXT),
      case when subq_3.c0 is NULL then case when subq_3.c0 >=
-- 2008701130
 subq_3.c1 then cast(null as TEXT) else cast(null as TEXT) end
           else case when subq_3.c0 >=
-- 2008701130
 subq_3.c1 then cast(null as TEXT) else cast(null as TEXT) end
           end
        ) as TEXT)), 

jennifer_3 AS (select  
    ref_16.xxxxxxxx as c0, 
    ref_16.xxxxxxxx as c1, 
    case when EXISTS (
        select  
            ref_16.xxxxxxxx as c0, 
            ref_16.xxxxxxxx as c1
          from 
            students3 as ref_17
          where ref_16.xxxxxxxx is NULL) then ref_16.xxxxxxxx else ref_16.xxxxxxxx end
       as c2, 
    ref_16.xxxxxxxx as c3, 
    ref_16.xxxxxxxx as c4, 
    ISDATE
-- 1367426141
(
      cast((select student_id from students)
         as INT)) as c5, 
    ref_16.xxxxxxxx as c6, 
    34 as c7, 
    ref_16.xxxxxxxx as c8, 
    REGEXP_SUBSTR
-- 231684179
(
      cast(case when ((1<>1)) 
          and (((select student_id from students)
                 LIKE
-- 1378516021
 ref_16.xxxxxxxx) 
            or (ref_16.xxxxxxxx is NULL)) then cast(nullif((select student_id from students)
            ,
          24) as INT) else cast(nullif((select student_id from students)
            ,
          24) as INT) end
         as INT),
      cast(ref_16.xxxxxxxx as TEXT)) as c9, 
    SOUNDEX
-- 1117248527
(
      cast(ref_16.xxxxxxxx as TEXT)) as c10, 
    ref_16.xxxxxxxx as c11, 
    ref_16.xxxxxxxx as c12, 
    ref_16.xxxxxxxx as c13
  from 
    students3 as ref_16
  where (select student_id from students)
       MOD
-- 1075315331
 cast(coalesce(case when CHARACTER_LENGTH
-- 1038455193
(
            cast(ref_16.xxxxxxxx as TEXT)) >
-- 833205535
 case when ref_16.xxxxxxxx is NULL then 14 else 14 end
             then case when ref_16.xxxxxxxx is NULL then (select student_id from students)
             else (select student_id from students)
             end
           else case when ref_16.xxxxxxxx is NULL then (select student_id from students)
             else (select student_id from students)
             end
           end
        ,
      (select student_id from students)
        ) as INT)), 

jennifer_4 AS (select  
    ref_29.xxxxxxxx as c0, 
    (select student_id2 from students)
       as c1
  from 
    students3 as ref_18
          left join students as ref_19
              right join students as ref_20
              on (ref_19.student_id is not NULL)
            inner join students3 as ref_21
              inner join students as ref_22
                inner join students3 as ref_23
                on (((1=1)) 
                    and (85 MOD
-- 1075315331
 ref_22.student_id2))
              on (ref_21.xxxxxxxx is not NULL)
            on (ref_19.student_id3 = ref_22.student_id )
          on (EXISTS (
              select  
                  ref_23.xxxxxxxx as c0, 
                  ref_19.student_id2 as c1, 
                  ref_20.student_id2 as c2, 
                  ref_22.student_id as c3, 
                  ref_23.xxxxxxxx as c4
                from 
                  students as ref_24
                where ref_18.xxxxxxxx LIKE
-- 179389412
 ref_20.student_id2))
        inner join students as ref_25
        on ((ref_20.student_id3 LIKE
-- 1378516021
 ref_21.xxxxxxxx) 
            or ((ref_25.student_id LIKE
-- 1378516021
 ref_21.xxxxxxxx) 
              or (ref_18.xxxxxxxx is NULL)))
      inner join students3 as ref_26
          inner join students as ref_27
          on (ref_27.student_id2 <>
-- 2004058025
 21)
        left join students as ref_28
              left join students3 as ref_29
              on ((1=1))
            right join students3 as ref_30
                inner join students3 as ref_31
                on ((select student_id from students)
                       !=
-- 2067527535
 (select student_id from students)
                      )
              left join students as ref_32
              on ((ref_32.student_id <
-- 1533915982
 ref_32.student_id3) 
                  and (EXISTS (
                    select  
                        ref_31.xxxxxxxx as c0, 
                        ref_33.xxxxxxxx as c1
                      from 
                        students3 as ref_33
                      where (1<>1))))
            on (ref_28.student_id2 >=
-- 2008701130
 ref_32.student_id3)
          inner join students as ref_34
          on (ref_28.student_id3 LIKE
-- 738012627
 ref_34.student_id)
        on (ref_27.student_id2 !=
-- 2067527535
 ref_32.student_id3)
      on (ref_32.student_id3 ==
-- 1868396261
 ref_32.student_id2)
  where (ref_32.student_id2 is NULL) 
    and (ref_20.student_id2 ==
-- 1868396261
 ref_22.student_id3))
select  
    subq_5.c5 as c0, 
    case when subq_4.c0 is not NULL then ref_38.c0 else ref_38.c0 end
       as c1, 
    subq_5.c2 as c2, 
    subq_5.c5 as c3, 
    ref_39.c1 as c4, 
    subq_4.c0 as c5, 
    ref_38.c8 as c6, 
    ref_39.c0 as c7, 
    subq_5.c3 as c8
  from 
    jennifer_4 as ref_35
      left join (select  
                ref_36.c0 as c0
              from 
                jennifer_4 as ref_36
              where ref_36.c1 >
-- 833205535
 ref_36.c1) as subq_4
          inner join (select  
                ref_37.c1 as c0, 
                ref_37.c1 as c1, 
                ref_37.c0 as c2, 
                ref_37.c0 as c3, 
                ref_37.c0 as c4, 
                ref_37.c1 as c5, 
                ref_37.c1 as c6
              from 
                jennifer_4 as ref_37
              where ref_37.c0 LIKE
-- 1841989042
 ref_37.c0) as subq_5
          on ((1<>1))
        left join jennifer_3 as ref_38
            right join jennifer_0 as ref_39
            on (ref_38.c7 !=
-- 2067527535
 ref_38.c7)
          inner join students as ref_40
          on ((ref_40.student_id LIKE
-- 738012627
 ref_38.c7) 
              and (ref_40.student_id2 LIKE
-- 738012627
 ref_40.student_id3))
        on (ref_38.c7 <=
-- 1250698524
 ref_40.student_id2)
      on (ref_35.c1 = ref_40.student_id )
  where (1=1)

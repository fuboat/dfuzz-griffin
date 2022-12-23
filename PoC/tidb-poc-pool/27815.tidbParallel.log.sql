WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0
  from 
    students as ref_0
      inner join (select  
            ref_2.xxxxxxxx as c0, 
            ref_3.xxxxxxxx as c1, 
            ref_1.student_id as c2, 
            ref_1.student_id2 as c3, 
            ref_1.student_id as c4, 
            ref_1.student_id2 as c5
          from 
            students as ref_1
                inner join students3 as ref_2
                on (ref_2.xxxxxxxx <>
-- 588219756
 ref_2.ttt)
              inner join students3 as ref_3
              on (ref_2.ttt &&
-- 1687926652
 ref_2.student_id4)
          where (((1=1)) 
              and (ref_3.ttt /
-- 841148365
 ref_2.ttt)) 
            or ((1<>1))) as subq_0
      on (((1=1)) 
          or (subq_0.c1 AND
-- 1974806403
 subq_0.c1))
  where subq_0.c0 <=
-- 776532036
 case when CRC32
-- 1158747661
(
          (select ttt from students3)
            ) XOR
-- 1899058025
 subq_0.c5 then ATAN2
-- 481928577
(
        case when subq_0.c4 <
-- 1272469786
 subq_0.c3 then 11 else 11 end
          ,
        null) else ATAN2
-- 481928577
(
        case when subq_0.c4 <
-- 1272469786
 subq_0.c3 then 11 else 11 end
          ,
        null) end
      ), 

jennifer_1 AS (select  
    subq_2.c1 as c0, 
    subq_1.c3 as c1, 
    subq_1.c6 as c2, 
    BIT_LENGTH
-- 213213171
(
      subq_2.c4) as c3, 
    case when (coalesce(ref_10.student_id,
            ref_12.student_id2) >=
-- 1908518808
 ref_10.student_id) 
        or (subq_2.c0 LIKE
-- 669908538
 subq_2.c2) then subq_2.c4 else subq_2.c4 end
       as c4, 
    ref_11.student_id4 as c5
  from 
    (select  
              ref_7.xxxxxxxx as c0, 
              ref_7.student_id4 as c1, 
              ref_7.xxxxxxxx as c2, 
              ref_7.ttt as c3, 
              ref_7.xxxxxxxx as c4, 
              (select student_id from students)
                 as c5, 
              ref_7.student_id4 as c6, 
              ref_7.ttt as c7, 
              ref_7.student_id4 as c8, 
              ref_7.ttt as c9, 
              ref_7.xxxxxxxx as c10, 
              ref_7.ttt as c11, 
              ref_7.xxxxxxxx as c12
            from 
              students3 as ref_7
            where ((1<>1)) 
              or (EXISTS (
                select  
                    ref_7.ttt as c0, 
                    ref_8.student_id2 as c1, 
                    ref_7.ttt as c2
                  from 
                    students as ref_8
                  where ref_8.student_id *
-- 111537764
 ref_7.xxxxxxxx))) as subq_1
        inner join (select  
                ref_9.ttt as c0, 
                ref_9.ttt as c1, 
                ref_9.ttt as c2, 
                82 as c3, 
                ref_9.xxxxxxxx as c4
              from 
                students3 as ref_9
              where (select student_id4 from students3)
                   /
-- 1987231011
 ref_9.xxxxxxxx) as subq_2
          inner join students as ref_10
          on (subq_2.c2 is NULL)
        on (subq_2.c2 <>
-- 1973387981
 subq_2.c3)
      inner join students3 as ref_11
        left join students as ref_12
        on ((1<>1))
      on (ref_10.student_id2 >=
-- 1137949908
 subq_2.c1)
  where subq_2.c0 is not NULL), 

jennifer_2 AS (select  
    ref_16.ttt as c0
  from 
    (select  
            ref_14.ttt as c0, 
            ref_13.student_id4 as c1, 
            ref_14.xxxxxxxx as c2, 
            ref_14.student_id4 as c3, 
            ref_15.ttt as c4, 
            ref_15.student_id4 as c5, 
            ref_13.ttt as c6, 
            ref_13.ttt as c7
          from 
            students3 as ref_13
              right join students3 as ref_14
                inner join students3 as ref_15
                on (ref_14.xxxxxxxx = ref_15.xxxxxxxx )
              on (ref_13.student_id4 = ref_14.student_id4 )
          where (1<>1)) as subq_3
      inner join students3 as ref_16
              inner join students3 as ref_17
                left join students as ref_18
                on (ref_18.student_id2 <>
-- 1967681095
 ref_17.ttt)
              on (ref_16.xxxxxxxx = ref_17.xxxxxxxx )
            inner join students3 as ref_19
            on (ref_16.student_id4 = ref_19.student_id4 )
          left join students as ref_20
          on (EXISTS (
              select  
                  ref_19.ttt as c0, 
                  ref_17.xxxxxxxx as c1, 
                  ref_19.student_id4 as c2, 
                  (select xxxxxxxx from students3)
                     as c3, 
                  12 as c4
                from 
                  students3 as ref_21
                where (1=1)))
        right join (select  
              ref_22.xxxxxxxx as c0
            from 
              students3 as ref_22
            where ((1=1)) 
              or (ref_22.student_id4 <
-- 1172755590
 null)) as subq_4
        on ((1=1))
      on ((subq_3.c4 &&
-- 402724286
 ref_17.xxxxxxxx) 
          and ((select student_id4 from students3)
               MOD
-- 2002495425
 subq_3.c0))
  where (select student_id2 from students)
       is NULL), 

jennifer_3 AS (select  
    subq_5.c1 as c0, 
    subq_5.c0 as c1, 
    case when EXISTS (
        select  
            ref_25.student_id4 as c0, 
            subq_5.c0 as c1, 
            ref_25.ttt as c2, 
            ref_25.xxxxxxxx as c3
          from 
            students3 as ref_25
          where (EXISTS (
              select  
                  ref_26.ttt as c0
                from 
                  students3 as ref_26
                where ref_26.ttt =
-- 476667372
 subq_5.c1)) 
            or (ref_25.ttt MOD
-- 1941690360
 ref_25.student_id4)) then subq_5.c0 else subq_5.c0 end
       as c2, 
    subq_5.c1 as c3, 
    (select student_id3 from students)
       as c4, 
    nullif(case when ((select xxxxxxxx from students3)
               is NULL) 
          or (EXISTS (
            select  
                ref_27.xxxxxxxx as c0, 
                subq_5.c1 as c1, 
                ref_27.ttt as c2, 
                subq_5.c0 as c3, 
                subq_5.c0 as c4, 
                ref_27.xxxxxxxx as c5
              from 
                students3 as ref_27
              where ref_27.ttt <
-- 496987743
 (select student_id from students)
                  )) then subq_5.c1 else subq_5.c1 end
        ,
      subq_5.c0) as c5, 
    (select xxxxxxxx from students3)
       as c6
  from 
    (select  
          ref_24.student_id3 as c0, 
          ref_23.student_id2 as c1
        from 
          students as ref_23
            inner join students as ref_24
            on ((1=1))
        where null >=
-- 950390868
 null) as subq_5
  where (subq_5.c0 is not NULL) 
    and ((case when EXISTS (
            select  
                subq_5.c1 as c0
              from 
                students3 as ref_28
                  inner join students as ref_29
                  on (ref_28.xxxxxxxx >
-- 1520223205
 ref_29.student_id2)
              where ref_29.student_id =
-- 555996658
 ref_28.xxxxxxxx) then case when EXISTS (
              select  
                  ref_30.student_id as c0, 
                  subq_5.c1 as c1, 
                  ref_30.student_id as c2, 
                  subq_5.c1 as c3, 
                  (select student_id2 from students)
                     as c4
                from 
                  students as ref_30
                where EXISTS (
                  select  
                      (select student_id4 from students3)
                         as c0, 
                      ref_31.student_id as c1, 
                      ref_31.student_id as c2, 
                      ref_30.student_id2 as c3, 
                      subq_5.c0 as c4
                    from 
                      students as ref_31
                    where null *
-- 1713258270
 ref_31.student_id3)) then null else null end
             else case when EXISTS (
              select  
                  ref_30.student_id as c0, 
                  subq_5.c1 as c1, 
                  ref_30.student_id as c2, 
                  subq_5.c1 as c3, 
                  (select student_id2 from students)
                     as c4
                from 
                  students as ref_30
                where EXISTS (
                  select  
                      (select student_id4 from students3)
                         as c0, 
                      ref_31.student_id as c1, 
                      ref_31.student_id as c2, 
                      ref_30.student_id2 as c3, 
                      subq_5.c0 as c4
                    from 
                      students as ref_31
                    where null *
-- 1713258270
 ref_31.student_id3)) then null else null end
             end
           ||
-- 733327814
 case when (select xxxxxxxx from students3)
               /
-- 1067854538
 subq_5.c1 then (select ttt from students3)
             else (select ttt from students3)
             end
          ) 
      and ((((subq_5.c0 %
-- 412776091
 subq_5.c1) 
            or ((select ttt from students3)
                 OR
-- 564325578
 null)) 
          and (null %
-- 1131176229
 subq_5.c0)) 
        and ((select ttt from students3)
             /
-- 213975407
 null)))), 

jennifer_4 AS (select  
    subq_6.c2 as c0, 
    subq_6.c14 as c1, 
    subq_6.c5 as c2
  from 
    (select  
          ref_32.student_id4 as c0, 
          ref_32.xxxxxxxx as c1, 
          ref_32.xxxxxxxx as c2, 
          ref_32.xxxxxxxx as c3, 
          JSON_KEYS
-- 701062795
(
            ref_32.student_id4) as c4, 
          case when ref_32.ttt /
-- 1186452551
 ref_32.student_id4 then ref_32.student_id4 else ref_32.student_id4 end
             as c5, 
          ref_32.ttt as c6, 
          ref_32.xxxxxxxx as c7, 
          ref_32.xxxxxxxx as c8, 
          ref_32.student_id4 as c9, 
          ref_32.student_id4 as c10, 
          (select student_id4 from students3)
             as c11, 
          ref_32.student_id4 as c12, 
          ref_32.xxxxxxxx as c13, 
          ref_32.xxxxxxxx as c14, 
          72 as c15, 
          ref_32.student_id4 as c16, 
          ref_32.student_id4 as c17, 
          ref_32.ttt as c18, 
          ref_32.xxxxxxxx as c19, 
          ref_32.ttt as c20, 
          ref_32.xxxxxxxx as c21, 
          ref_32.student_id4 as c22
        from 
          students3 as ref_32
        where ref_32.ttt >
-- 846942590
 ref_32.xxxxxxxx) as subq_6
  where (nullif(subq_6.c16,
        subq_6.c11) XOR
-- 1826620483
 subq_6.c11) 
    and (subq_6.c2 is not NULL)), 

jennifer_5 AS (select  
    subq_7.c0 as c0, 
    subq_7.c1 as c1
  from 
    (select  
          (select ttt from students3)
             as c0, 
          ref_37.student_id as c1
        from 
          students3 as ref_33
            inner join students as ref_34
              left join students as ref_35
                  left join students as ref_36
                  on ((ref_35.student_id2 is not NULL) 
                      or (ref_35.student_id XOR
-- 1647149314
 null))
                left join students as ref_37
                on (ref_35.student_id is NULL)
              on (ref_34.student_id3 = ref_35.student_id )
            on (ref_33.student_id4 = ref_36.student_id )
        where ref_33.ttt >=
-- 950390868
 ref_33.xxxxxxxx) as subq_7
  where (subq_7.c0 AND
-- 474613996
 atan2
-- 911622560
(
        case when EXISTS (
            select  
                subq_7.c0 as c0, 
                ref_38.student_id as c1, 
                ref_38.student_id as c2, 
                subq_7.c1 as c3, 
                ref_38.student_id as c4, 
                ref_38.student_id as c5, 
                subq_7.c1 as c6
              from 
                students as ref_38
              where subq_7.c0 is not NULL) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        subq_7.c0)) 
    and (subq_7.c1 <
-- 1272469786
 subq_7.c1))
select  
    ref_41.c1 as c0, 
    ref_41.c4 as c1, 
    subq_8.c1 as c2
  from 
    jennifer_4 as ref_39
          right join jennifer_0 as ref_40
          on (ref_39.c1 |
-- 29777560
 (select student_id from students)
                )
        inner join jennifer_1 as ref_41
        on (ref_39.c2 ^
-- 802205057
 ref_40.c0)
      right join (select  
            ref_43.xxxxxxxx as c0, 
            39 as c1, 
            ref_45.student_id3 as c2, 
            ref_45.student_id3 as c3, 
            ref_43.student_id4 as c4, 
            ref_42.student_id3 as c5, 
            82 as c6
          from 
            students as ref_42
              inner join students3 as ref_43
                inner join students as ref_44
                  inner join students as ref_45
                  on (ref_45.student_id2 is NULL)
                on ((ref_45.student_id3 is not NULL) 
                    or ((1=1)))
              on (ref_43.xxxxxxxx =
-- 1389867269
 ref_43.ttt)
          where (ref_43.xxxxxxxx is NULL) 
            or ((EXISTS (
                select  
                    ref_45.student_id3 as c0, 
                    ref_45.student_id3 as c1, 
                    (select student_id3 from students)
                       as c2, 
                    ref_42.student_id as c3, 
                    ref_45.student_id as c4, 
                    ref_42.student_id2 as c5, 
                    ref_44.student_id2 as c6, 
                    ref_45.student_id as c7, 
                    ref_45.student_id as c8, 
                    ref_46.c0 as c9, 
                    ref_46.c0 as c10, 
                    ref_46.c0 as c11, 
                    55 as c12, 
                    ref_45.student_id2 as c13, 
                    ref_42.student_id3 as c14, 
                    ref_43.xxxxxxxx as c15, 
                    ref_43.student_id4 as c16, 
                    ref_44.student_id as c17, 
                    ref_46.c0 as c18, 
                    ref_42.student_id2 as c19
                  from 
                    jennifer_2 as ref_46
                  where (1=1))) 
              or (ref_43.xxxxxxxx OR
-- 309198987
 (select student_id4 from students3)
                  ))) as subq_8
      on (VALUES
-- 326127303
(
            ref_41.c1) >
-- 1371499336
 ref_41.c1)
  where subq_8.c1 LIKE
-- 1472576335
 ref_41.c5

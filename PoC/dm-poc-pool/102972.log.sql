WITH 
jennifer_0 AS (select  
    case when NOT
-- 269441500
(
          cast(subq_0.c13 as VARCHAR)) <=
-- 424238335
 subq_0.c27 then ref_2.student_id else ref_2.student_id end
       as c0, 
    ref_2.student_id as c1, 
    ref_6.student_id4 as c2, 
    subq_0.c3 as c3, 
    ref_5.student_id3 as c4, 
    ref_4.student_id4 as c5, 
    ref_3.student_id5 as c6, 
    subq_0.c27 as c7, 
    ref_4.student_id4 as c8, 
    LCASE
-- 2114738097
(
      cast(subq_0.c7 as VARCHAR)) as c9, 
    ref_2.student_id3 as c10, 
    ref_4.student_id5 as c11, 
    ref_5.student_id3 as c12, 
    SUBSTRING
-- 2027907669
(
      cast(subq_0.c4 as VARCHAR)) as c13, 
    ref_4.student_id5 as c14, 
    subq_0.c3 as c15, 
    subq_0.c4 as c16, 
    ref_3.student_id5 as c17, 
    subq_0.c10 as c18, 
    ref_4.student_id5 as c19, 
    ref_5.student_id3 as c20, 
    LOG10
-- 1409959708
(
      cast(cast(coalesce(cast(null as VARCHAR),
        case when ref_2.student_id MOD
-- 783368690
 ref_3.student_id4 then ref_8.student_id else ref_8.student_id end
          ) as VARCHAR) as VARCHAR)) as c21, 
    subq_0.c3 as c22, 
    ref_3.student_id4 as c23
  from 
    (select  
            ref_0.student_id3 as c0, 
            ref_1.student_id3 as c1, 
            ref_1.student_id as c2, 
            ref_1.student_id3 as c3, 
            ref_1.student_id as c4, 
            ref_0.student_id3 as c5, 
            ref_1.student_id as c6, 
            ref_1.student_id as c7, 
            ref_0.student_id as c8, 
            ref_1.student_id3 as c9, 
            ref_0.student_id3 as c10, 
            ref_0.student_id as c11, 
            ref_1.student_id3 as c12, 
            ref_1.student_id3 as c13, 
            ref_1.student_id3 as c14, 
            17 as c15, 
            5 as c16, 
            ref_1.student_id3 as c17, 
            ref_0.student_id as c18, 
            ref_0.student_id3 as c19, 
            ref_1.student_id as c20, 
            ref_1.student_id3 as c21, 
            (select student_id3 from students)
               as c22, 
            ref_0.student_id3 as c23, 
            ref_0.student_id as c24, 
            ref_1.student_id3 as c25, 
            ref_1.student_id3 as c26, 
            ref_0.student_id3 as c27
          from 
            students as ref_0
              left join students as ref_1
              on (ref_0.student_id ==
-- 596516649
 ref_1.student_id3)
          where ref_0.student_id >
-- 1189641421
 ref_1.student_id3) as subq_0
      left join students as ref_2
        inner join students3 as ref_3
              left join students3 as ref_4
              on (ref_4.student_id4 <
-- 1957747793
 ref_4.student_id4)
            right join students as ref_5
              right join students3 as ref_6
              on (EXISTS (
                  select  
                      ref_5.student_id3 as c0
                    from 
                      students3 as ref_7
                    where ref_6.student_id4 >=
-- 1025202362
 ref_6.student_id4))
            on ((ref_6.student_id4 !=
-- 1804289383
 cast(null as VARCHAR)) 
                or (ref_5.student_id3 !=
-- 1804289383
 ref_5.student_id3))
          inner join students as ref_8
          on (ref_5.student_id = ref_8.student_id )
        on (ref_2.student_id3 LIKE
-- 1350490027
 ref_2.student_id3)
      on ((ref_2.student_id ==
-- 596516649
 subq_0.c23) 
          or (subq_0.c1 LIKE
-- 1350490027
 cast(null as VARCHAR)))
  where subq_0.c1 >=
-- 1025202362
 ref_2.student_id), 

jennifer_1 AS (select  
    subq_1.c3 as c0
  from 
    (select  
          ref_9.student_id5 as c0, 
          77 as c1, 
          ref_9.student_id5 as c2, 
          cast(nullif(ref_9.student_id4,
            ref_9.student_id4) as VARCHAR) as c3
        from 
          students3 as ref_9
        where EXISTS (
          select  
              (select student_id3 from students)
                 as c0, 
              ref_10.student_id5 as c1, 
              ref_9.student_id4 as c2, 
              ref_9.student_id5 as c3, 
              ref_11.student_id as c4, 
              ref_9.student_id5 as c5
            from 
              students3 as ref_10
                  inner join students as ref_11
                  on ((cast(null as VARCHAR) LIKE
-- 1350490027
 ref_11.student_id) 
                      or (ref_9.student_id4 <=
-- 424238335
 ref_9.student_id4))
                inner join students3 as ref_12
                on ((cast(null as VARCHAR) >
-- 1189641421
 ref_12.student_id4) 
                    or (ref_11.student_id3 <>
-- 719885386
 ref_12.student_id4))
            where (ref_10.student_id5 is not NULL) 
              and ((1<>1)))) as subq_1
  where subq_1.c3 is NULL), 

jennifer_2 AS (select  
    ref_13.student_id5 as c0, 
    ref_13.student_id5 as c1, 
    ref_13.student_id4 as c2, 
    INSTR
-- 927612902
(
      cast(ref_13.student_id4 as VARCHAR),
      cast(ref_13.student_id4 as VARCHAR)) as c3, 
    ref_13.student_id4 as c4, 
    ref_13.student_id5 as c5, 
    ref_13.student_id5 as c6, 
    ref_13.student_id4 as c7, 
    ref_13.student_id5 as c8, 
    ref_13.student_id5 as c9
  from 
    students3 as ref_13
  where (ref_13.student_id4 ==
-- 596516649
 ref_13.student_id4) 
    or ((1<>1))), 

jennifer_3 AS (select  
    37 as c0, 
    ref_20.student_id3 as c1, 
    ref_15.student_id as c2
  from 
    (select  
            ref_14.student_id3 as c0, 
            ref_14.student_id as c1, 
            ref_14.student_id3 as c2
          from 
            students as ref_14
          where cast(null as VARCHAR) !=
-- 1804289383
 ref_14.student_id3) as subq_2
      right join students as ref_15
          left join students3 as ref_16
              left join students3 as ref_17
                inner join students3 as ref_18
                on ((ref_18.student_id4 <>
-- 719885386
 ref_18.student_id4) 
                    and ((1<>1)))
              on (80 is not NULL)
            right join students3 as ref_19
              left join students as ref_20
              on (ref_20.student_id <>
-- 719885386
 ref_19.student_id4)
            on (ref_17.student_id4 = ref_19.student_id4 )
          on (ref_15.student_id =
-- 1649760492
 ref_18.student_id4)
        inner join students3 as ref_21
        on (ref_20.student_id =
-- 1649760492
 ref_19.student_id4)
      on (subq_2.c1 = ref_15.student_id )
  where ref_20.student_id <=
-- 424238335
 ref_16.student_id4), 

jennifer_4 AS (select  
    subq_3.c0 as c0, 
    (select student_id4 from students3)
       as c1, 
    subq_3.c4 as c2, 
    GREATEST
-- 1984210012
(
      cast(case when subq_3.c5 MOD
-- 783368690
 subq_3.c1 then subq_3.c5 else subq_3.c5 end
         as VARCHAR),
      cast(subq_3.c4 as VARCHAR)) as c3, 
    subq_3.c3 as c4, 
    subq_3.c3 as c5, 
    subq_3.c5 as c6, 
    CHAR_LENGTH
-- 1656478042
(
      cast(subq_3.c4 as VARCHAR)) as c7, 
    subq_3.c1 as c8, 
    subq_3.c0 as c9, 
    subq_3.c5 as c10
  from 
    (select  
          ref_22.student_id4 as c0, 
          ref_25.student_id4 as c1, 
          ref_23.student_id as c2, 
          ref_25.student_id5 as c3, 
          ref_23.student_id as c4, 
          ref_22.student_id4 as c5
        from 
          students3 as ref_22
            inner join students as ref_23
              inner join students as ref_24
                inner join students3 as ref_25
                on (ref_24.student_id3 = ref_25.student_id4 )
              on (ref_25.student_id4 <=
-- 424238335
 ref_25.student_id4)
            on ((1=1))
        where ref_25.student_id4 LIKE
-- 1350490027
 ref_24.student_id3) as subq_3
  where subq_3.c5 <
-- 1957747793
 cast(null as VARCHAR)), 

jennifer_5 AS (select  
    ref_26.student_id3 as c0, 
    ref_26.student_id3 as c1, 
    ref_26.student_id3 as c2, 
    ref_26.student_id3 as c3, 
    ref_26.student_id as c4, 
    ref_26.student_id3 as c5, 
    36 as c6, 
    ref_26.student_id as c7, 
    ref_26.student_id as c8, 
    ref_26.student_id as c9, 
    ref_26.student_id as c10, 
    ref_26.student_id3 as c11, 
    case when ref_26.student_id3 ==
-- 596516649
 ref_26.student_id3 then ref_26.student_id else ref_26.student_id end
       as c12, 
    ref_26.student_id as c13
  from 
    students as ref_26
  where 39 is NULL), 

jennifer_6 AS (select  
    subq_4.c1 as c0, 
    subq_4.c1 as c1, 
    subq_4.c1 as c2
  from 
    (select  
          ref_27.student_id as c0, 
          ref_28.student_id3 as c1, 
          ref_28.student_id as c2
        from 
          students as ref_27
            inner join students as ref_28
            on (ref_27.student_id LIKE
-- 1350490027
 (select student_id4 from students3)
                  )
        where ((1=1)) 
          or (ref_28.student_id3 >=
-- 1025202362
 ref_28.student_id3)) as subq_4
  where subq_4.c1 >=
-- 1025202362
 (select student_id4 from students3)
      ), 

jennifer_7 AS (select  
    subq_5.c2 as c0, 
    subq_5.c0 as c1, 
    subq_5.c1 as c2, 
    subq_5.c0 as c3, 
    (select student_id from students)
       as c4, 
    (select student_id5 from students3)
       as c5, 
    subq_5.c0 as c6
  from 
    (select  
          ref_29.student_id5 as c0, 
          ref_29.student_id4 as c1, 
          ref_29.student_id4 as c2
        from 
          students3 as ref_29
        where ref_29.student_id5 is not NULL) as subq_5
  where (subq_5.c2 LIKE
-- 1350490027
 subq_5.c1) 
    and (subq_5.c2 =
-- 1649760492
 subq_5.c1)), 

jennifer_8 AS (select  
    ref_30.student_id5 as c0, 
    ref_30.student_id4 as c1, 
    ref_30.student_id4 as c2, 
    ref_30.student_id4 as c3, 
    ref_30.student_id5 as c4, 
    ref_30.student_id5 as c5
  from 
    students3 as ref_30
  where ref_30.student_id4 ==
-- 596516649
 ref_30.student_id4), 

jennifer_9 AS (select  
    subq_6.c0 as c0, 
    subq_6.c0 as c1, 
    ref_31.student_id as c2, 
    ref_31.student_id3 as c3, 
    ref_31.student_id as c4, 
    ref_31.student_id as c5, 
    subq_6.c1 as c6, 
    (select student_id5 from students3)
       as c7, 
    ref_31.student_id3 as c8, 
    subq_6.c1 as c9, 
    case when ((1=1)) 
        or (cast(nullif(ref_31.student_id3,
            ref_31.student_id3) as VARCHAR) MOD
-- 783368690
 cast(coalesce(ref_31.student_id,
            ref_31.student_id) as VARCHAR)) then ref_31.student_id3 else ref_31.student_id3 end
       as c10, 
    subq_6.c0 as c11, 
    subq_6.c1 as c12, 
    subq_6.c0 as c13, 
    subq_6.c1 as c14
  from 
    students as ref_31
      inner join (select  
            (select student_id4 from students3)
               as c0, 
            ref_33.student_id5 as c1
          from 
            students as ref_32
              right join students3 as ref_33
              on (ref_32.student_id >=
-- 1025202362
 ref_32.student_id3)
          where ref_32.student_id3 ==
-- 596516649
 ref_33.student_id4) as subq_6
      on ((ref_31.student_id3 >=
-- 1025202362
 cast(null as VARCHAR)) 
          and (subq_6.c0 ==
-- 596516649
 subq_6.c0))
  where subq_6.c0 is not NULL)
select  
    ref_40.student_id4 as c0, 
    5 as c1, 
    ref_38.student_id5 as c2, 
    ref_38.student_id4 as c3, 
    ref_45.student_id5 as c4, 
    ref_41.c1 as c5, 
    ref_45.student_id4 as c6
  from 
    jennifer_9 as ref_34
            left join students3 as ref_35
                inner join jennifer_5 as ref_36
                  inner join jennifer_8 as ref_37
                  on (ref_36.c0 = ref_37.c1 )
                on (ref_35.student_id4 = ref_36.c0 )
              right join students3 as ref_38
              on ((ref_37.c0 is not NULL) 
                  and (ref_36.c13 LIKE
-- 1350490027
 ref_36.c12))
            on (ref_34.c1 >=
-- 1025202362
 ref_38.student_id4)
          left join jennifer_3 as ref_39
          on (ref_37.c2 is not NULL)
        left join students3 as ref_40
            right join jennifer_3 as ref_41
            on (ref_40.student_id4 = ref_41.c1 )
          inner join students3 as ref_42
              inner join jennifer_3 as ref_43
              on (EXISTS (
                  select  
                      ref_44.student_id5 as c0, 
                      ref_44.student_id4 as c1, 
                      ref_42.student_id5 as c2, 
                      ref_42.student_id5 as c3, 
                      ref_42.student_id4 as c4, 
                      (select student_id from students)
                         as c5, 
                      ref_43.c0 as c6, 
                      ref_44.student_id4 as c7, 
                      ref_43.c1 as c8, 
                      ref_42.student_id5 as c9, 
                      ref_42.student_id4 as c10, 
                      ref_42.student_id5 as c11, 
                      ref_42.student_id5 as c12, 
                      ref_42.student_id5 as c13, 
                      (select student_id5 from students3)
                         as c14, 
                      11 as c15, 
                      ref_43.c2 as c16, 
                      ref_42.student_id4 as c17, 
                      ref_43.c1 as c18
                    from 
                      students3 as ref_44
                    where ref_43.c2 =
-- 1649760492
 cast(null as VARCHAR)))
            inner join students3 as ref_45
            on (ref_43.c2 = ref_45.student_id4 )
          on ((ref_41.c2 >=
-- 1025202362
 ref_43.c2) 
              or (((1<>1)) 
                and ((select student_id from students)
                     >=
-- 1025202362
 ref_43.c1)))
        on (ref_35.student_id4 = ref_42.student_id4 )
      left join (select  
            ref_46.c1 as c0, 
            ref_46.c11 as c1, 
            ref_46.c13 as c2
          from 
            jennifer_5 as ref_46
          where (1<>1)) as subq_7
      on ((ref_36.c2 >=
-- 1025202362
 ref_36.c7) 
          and ((1=1)))
  where ISNUMERIC
-- 894429689
(
      cast(ref_35.student_id4 as VARCHAR)) MOD
-- 783368690
 ref_36.c11

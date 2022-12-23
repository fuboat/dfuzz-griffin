WITH 
jennifer_0 AS (select  
    ref_4.student_id3 as c0, 
    ref_1.student_id3 as c1, 
    ref_1.student_id as c2, 
    ref_4.student_id as c3, 
    (select student_id4 from students3)
       as c4, 
    coalesce(coalesce(ref_8.xxxxxxxx,
        ref_10.xxxxxxxx),
      ref_8.xxxxxxxx) as c5
  from 
    students3 as ref_0
            right join students as ref_1
                inner join students3 as ref_2
                on (ref_1.student_id = ref_2.student_id4 )
              left join students as ref_3
                  left join students as ref_4
                  on ((1=1))
                left join students3 as ref_5
                on (ref_5.ttt *
-- 1713258270
 ref_3.student_id)
              on (ref_1.student_id2 = ref_3.student_id )
            on (38 |
-- 1859031536
 ref_5.xxxxxxxx)
          inner join students as ref_6
                  inner join students as ref_7
                  on (((1=1)) 
                      or (ref_7.student_id2 XOR
-- 1584710873
 null))
                inner join students3 as ref_8
                on (53 /
-- 2130794395
 ref_8.ttt)
              inner join students as ref_9
              on ((select ttt from students3)
                     |
-- 1372261796
 ref_8.xxxxxxxx)
            inner join students3 as ref_10
            on ((1<>1))
          on (ref_8.ttt >=
-- 1411154259
 ref_9.student_id)
        left join students3 as ref_11
        on (ref_10.ttt MOD
-- 1887658390
 ref_7.student_id3)
      inner join students3 as ref_12
      on (ref_10.student_id4 = ref_12.student_id4 )
  where (ref_10.xxxxxxxx &&
-- 327254586
 ref_3.student_id2) 
    or (EXISTS (
      select  
          (select ttt from students3)
             as c0, 
          ref_11.ttt as c1, 
          ref_12.xxxxxxxx as c2
        from 
          students3 as ref_13
        where (1=1)))), 

jennifer_1 AS (select  
    nullif(39,
      subq_0.c3) as c0, 
    subq_0.c0 as c1, 
    subq_0.c6 as c2, 
    subq_0.c5 as c3
  from 
    (select  
          ref_14.student_id as c0, 
          ref_14.student_id as c1, 
          ref_14.student_id3 as c2, 
          ref_14.student_id as c3, 
          ref_14.student_id2 as c4, 
          ref_14.student_id2 as c5, 
          ref_14.student_id3 as c6
        from 
          students as ref_14
        where (select xxxxxxxx from students3)
             ||
-- 733327814
 ref_14.student_id3) as subq_0
  where ((1<>1)) 
    and (subq_0.c4 <=
-- 1143408282
 subq_0.c4)), 

jennifer_2 AS (select  
    (select student_id from students)
       as c0, 
    ref_22.student_id3 as c1, 
    subq_1.c4 as c2
  from 
    (select  
                ref_15.student_id3 as c0, 
                ref_15.student_id2 as c1, 
                ref_15.student_id3 as c2, 
                ref_15.student_id2 as c3, 
                ref_15.student_id3 as c4
              from 
                students as ref_15
              where (1=1)) as subq_1
          right join students as ref_16
          on (subq_1.c2 = ref_16.student_id )
        inner join students3 as ref_17
          inner join students as ref_18
                right join students3 as ref_19
                on ((ref_19.xxxxxxxx MOD
-- 1186631626
 ref_18.student_id3) 
                    or ((1=1)))
              right join students3 as ref_20
              on ((1=1))
            inner join students3 as ref_21
              right join students as ref_22
              on ((ref_21.ttt >
-- 1635905385
 ref_21.ttt) 
                  and (ref_21.student_id4 *
-- 1622597488
 ref_21.xxxxxxxx))
            on ((1=1))
          on ((EXISTS (
                select  
                    ref_22.student_id2 as c0
                  from 
                    students3 as ref_23
                  where ref_20.ttt &&
-- 402724286
 (select xxxxxxxx from students3)
                      )) 
              or (ref_20.xxxxxxxx &
-- 1975960378
 ref_21.xxxxxxxx))
        on (ref_17.ttt <>
-- 1472713773
 ref_19.xxxxxxxx)
      inner join students as ref_24
      on (ref_22.student_id2 %
-- 1973594324
 ref_19.ttt)
  where (VALUES
-- 1851329519
(
        ref_19.xxxxxxxx) <
-- 1351797369
 ref_20.ttt) 
    or (ref_21.xxxxxxxx &
-- 1975960378
 ref_19.xxxxxxxx)), 

jennifer_3 AS (select  
    ref_26.student_id3 as c0, 
    ref_25.xxxxxxxx as c1, 
    ref_27.xxxxxxxx as c2, 
    ref_26.student_id as c3, 
    ref_25.xxxxxxxx as c4, 
    ref_28.student_id as c5
  from 
    students3 as ref_25
        inner join students as ref_26
            inner join students3 as ref_27
            on (ref_27.ttt >=
-- 1411154259
 ref_27.student_id4)
          inner join students as ref_28
          on (ref_27.xxxxxxxx &&
-- 631704567
 ref_27.ttt)
        on (ref_25.xxxxxxxx MOD
-- 1276673168
 ref_27.xxxxxxxx)
      right join (select  
            ref_29.ttt as c0, 
            ref_29.xxxxxxxx as c1
          from 
            students3 as ref_29
          where ref_29.xxxxxxxx <
-- 1450573622
 ref_29.student_id4) as subq_2
      on (ref_27.xxxxxxxx = subq_2.c1 )
  where ref_27.xxxxxxxx >=
-- 501772890
 ref_28.student_id3), 

jennifer_4 AS (select  
    ref_30.student_id as c0, 
    case when (LOG
-- 604969710
(
            ref_30.student_id2) |
-- 371653516
 (select student_id4 from students3)
            ) 
        and ((select ttt from students3)
             %
-- 1914544919
 (select xxxxxxxx from students3)
            ) then case when (((select ttt from students3)
                 !=
-- 596516649
 (select xxxxxxxx from students3)
                ) 
            and (((ref_30.student_id2 <
-- 601385644
 (select ttt from students3)
                    ) 
                and (null <=
-- 1665947468
 ref_30.student_id)) 
              or ((ref_30.student_id3 <
-- 722308542
 (select xxxxxxxx from students3)
                    ) 
                or ((select student_id from students)
                     is NULL)))) 
          and ((select ttt from students3)
               >
-- 1635905385
 null) then ref_30.student_id3 else ref_30.student_id3 end
         else case when (((select ttt from students3)
                 !=
-- 596516649
 (select xxxxxxxx from students3)
                ) 
            and (((ref_30.student_id2 <
-- 601385644
 (select ttt from students3)
                    ) 
                and (null <=
-- 1665947468
 ref_30.student_id)) 
              or ((ref_30.student_id3 <
-- 722308542
 (select xxxxxxxx from students3)
                    ) 
                or ((select student_id from students)
                     is NULL)))) 
          and ((select ttt from students3)
               >
-- 1635905385
 null) then ref_30.student_id3 else ref_30.student_id3 end
         end
       as c1
  from 
    students as ref_30
  where ref_30.student_id2 is not NULL), 

jennifer_5 AS (select  
    ref_32.student_id2 as c0, 
    subq_3.c0 as c1, 
    ref_32.student_id as c2, 
    ref_32.student_id2 as c3, 
    ref_32.student_id3 as c4, 
    MAKEDATE
-- 147775927
(
      (select ttt from students3)
        ,
      coalesce((select ttt from students3)
          ,
        null)) as c5, 
    ref_32.student_id as c6, 
    subq_3.c1 as c7, 
    (select xxxxxxxx from students3)
       as c8
  from 
    (select  
            ref_31.student_id3 as c0, 
            ref_31.student_id2 as c1
          from 
            students as ref_31
          where (select ttt from students3)
               =
-- 476667372
 24) as subq_3
      inner join students as ref_32
      on (ref_32.student_id XOR
-- 478034945
 subq_3.c1)
  where (select ttt from students3)
       !=
-- 1957747793
 ref_32.student_id2)
select  
    ref_33.c0 as c0, 
    ref_33.c1 as c1
  from 
    jennifer_2 as ref_33
  where EXISTS (
    select  
        ref_33.c2 as c0, 
        ref_33.c2 as c1, 
        ref_33.c1 as c2, 
        ref_33.c2 as c3, 
        26 as c4
      from 
        students3 as ref_34
      where (ref_33.c0 <>
-- 1967681095
 ref_34.ttt) 
        or ((1<>1)))

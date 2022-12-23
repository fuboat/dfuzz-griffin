WITH 
jennifer_0 AS (select  
    ref_0.student_id4 as c0
  from 
    students3 as ref_0
  where (((select student_id4 from students3)
           &
-- 243520118
 ref_0.student_id4) 
      or ((select xxxxxxxx from students3)
           is NULL)) 
    or ((ref_0.ttt MOD
-- 1401751969
 ref_0.ttt) 
      and (ref_0.student_id4 is not NULL))), 

jennifer_1 AS (select  
    (select student_id2 from students)
       as c0, 
    subq_0.c7 as c1, 
    subq_0.c2 as c2, 
    subq_0.c3 as c3, 
    subq_0.c0 as c4, 
    subq_0.c3 as c5, 
    subq_0.c7 as c6, 
    subq_0.c7 as c7, 
    subq_0.c4 as c8, 
    subq_0.c0 as c9, 
    case when subq_0.c0 is NULL then subq_0.c5 else subq_0.c5 end
       as c10, 
    subq_0.c7 as c11
  from 
    (select  
          ref_4.student_id as c0, 
          ref_1.xxxxxxxx as c1, 
          79 as c2, 
          ref_1.student_id4 as c3, 
          ref_3.xxxxxxxx as c4, 
          ref_2.ttt as c5, 
          ref_5.student_id3 as c6, 
          ref_5.student_id as c7
        from 
          students3 as ref_1
            inner join students3 as ref_2
                  inner join students3 as ref_3
                  on (((1=1)) 
                      or (ref_2.xxxxxxxx is NULL))
                inner join students as ref_4
                on (ref_2.xxxxxxxx ^
-- 1364691225
 ref_4.student_id)
              inner join students as ref_5
              on (ref_5.student_id2 is not NULL)
            on (ref_1.student_id4 = ref_3.student_id4 )
        where ref_2.ttt is NULL) as subq_0
  where subq_0.c5 &
-- 1953380895
 subq_0.c1), 

jennifer_2 AS (select  
    85 as c0, 
    (select student_id3 from students)
       as c1, 
    subq_1.c1 as c2, 
    subq_2.c1 as c3, 
    subq_2.c0 as c4, 
    subq_2.c0 as c5, 
    subq_1.c0 as c6, 
    subq_1.c1 as c7, 
    subq_2.c1 as c8, 
    (select student_id2 from students)
       as c9, 
    subq_1.c0 as c10, 
    subq_2.c1 as c11, 
    case when (1=1) then (select student_id4 from students3)
         else (select student_id4 from students3)
         end
       as c12, 
    subq_2.c0 as c13, 
    subq_2.c0 as c14, 
    subq_2.c0 as c15, 
    subq_2.c1 as c16, 
    subq_1.c1 as c17, 
    COALESCE
-- 1603946703
(
      subq_2.c0,
      subq_2.c2) as c18
  from 
    (select  
            ref_6.student_id4 as c0, 
            ref_6.xxxxxxxx as c1
          from 
            students3 as ref_6
          where (ref_6.ttt ^
-- 1450123899
 ref_6.xxxxxxxx) 
            or (((1<>1)) 
              and ((1<>1)))) as subq_1
      left join (select  
            ref_7.xxxxxxxx as c0, 
            ref_7.student_id4 as c1, 
            ref_7.student_id4 as c2
          from 
            students3 as ref_7
          where ref_7.ttt is not NULL) as subq_2
      on (((subq_2.c0 is NULL) 
            or (EXISTS (
              select  
                  ref_8.ttt as c0, 
                  subq_1.c1 as c1, 
                  subq_2.c2 as c2
                from 
                  students3 as ref_8
                where 93 *
-- 1021843957
 ref_8.xxxxxxxx))) 
          and (null |
-- 710012194
 subq_2.c1))
  where (subq_1.c1 =
-- 560243803
 coalesce((select ttt from students3)
          ,
        (select ttt from students3)
          )) 
    and (subq_1.c1 /
-- 283822651
 case when subq_2.c1 is NULL then null else null end
        )), 

jennifer_3 AS (select  
    subq_3.c1 as c0, 
    ref_15.student_id as c1
  from 
    (select  
              ref_11.student_id2 as c0, 
              ref_11.student_id as c1, 
              ref_11.student_id2 as c2, 
              ref_9.ttt as c3, 
              ref_9.ttt as c4, 
              (select xxxxxxxx from students3)
                 as c5, 
              ref_9.student_id4 as c6, 
              (select ttt from students3)
                 as c7, 
              ref_9.student_id4 as c8, 
              ref_9.student_id4 as c9, 
              ref_11.student_id3 as c10
            from 
              students3 as ref_9
                inner join students3 as ref_10
                  inner join students as ref_11
                  on (ref_11.student_id is not NULL)
                on (ref_9.xxxxxxxx = ref_10.xxxxxxxx )
            where ((select xxxxxxxx from students3)
                   &&
-- 671723872
 ref_10.xxxxxxxx) 
              and (ref_11.student_id2 LIKE
-- 947186516
 ref_9.student_id4)) as subq_3
        right join students as ref_12
        on ((subq_3.c2 is not NULL) 
            and ((1=1)))
      left join students3 as ref_13
          inner join students3 as ref_14
          on (ref_13.ttt = ref_14.ttt )
        inner join students as ref_15
        on ((ref_15.student_id |
-- 1254703081
 null) 
            and (ref_13.xxxxxxxx MOD
-- 675223915
 ref_14.xxxxxxxx))
      on (subq_3.c7 |
-- 1636244866
 subq_3.c7)
  where (1=1)), 

jennifer_4 AS (select  
    ref_18.student_id3 as c0, 
    subq_4.c3 as c1, 
    FLOOR
-- 1487884947
(
      subq_4.c5) as c2, 
    ref_18.student_id as c3, 
    ref_18.student_id3 as c4
  from 
    (select  
            ref_16.xxxxxxxx as c0, 
            ref_17.xxxxxxxx as c1, 
            ref_17.ttt as c2, 
            ref_16.student_id4 as c3, 
            ref_17.xxxxxxxx as c4, 
            ref_16.xxxxxxxx as c5, 
            ref_17.ttt as c6, 
            ref_17.xxxxxxxx as c7
          from 
            students3 as ref_16
              inner join students3 as ref_17
              on (ref_16.student_id4 |
-- 1254703081
 ref_17.xxxxxxxx)
          where ref_17.student_id4 !=
-- 951635766
 ref_17.ttt) as subq_4
      inner join students as ref_18
      on (null ^
-- 1178863856
 subq_4.c2)
  where (subq_4.c3 is NULL) 
    or ((1=1)))
select  
    subq_5.c2 as c0, 
    ref_23.student_id as c1, 
    ref_25.c3 as c2, 
    subq_6.c0 as c3, 
    ref_24.c11 as c4, 
    ref_25.c0 as c5
  from 
    (select  
            ref_20.xxxxxxxx as c0, 
            ref_21.ttt as c1, 
            (select xxxxxxxx from students3)
               as c2
          from 
            students3 as ref_19
                right join students3 as ref_20
                on (ref_19.xxxxxxxx = ref_20.xxxxxxxx )
              left join students3 as ref_21
              on (((ref_21.ttt &
-- 1953380895
 ref_20.xxxxxxxx) 
                    or (ref_19.ttt !=
-- 1901123006
 ref_20.xxxxxxxx)) 
                  and (ref_20.student_id4 =
-- 589993714
 ref_19.ttt))
          where ref_20.ttt |
-- 1636244866
 ref_21.ttt) as subq_5
      left join (select  
              (select student_id4 from students3)
                 as c0, 
              ref_22.c0 as c1
            from 
              jennifer_0 as ref_22
            where (select ttt from students3)
                 /
-- 477412137
 null) as subq_6
        inner join students as ref_23
            inner join jennifer_2 as ref_24
              left join jennifer_4 as ref_25
              on (ref_25.c4 is not NULL)
            on (ref_24.c7 >
-- 1724218169
 ref_24.c18)
          right join jennifer_4 as ref_26
          on ((1<>1))
        on (ref_24.c5 >
-- 1724218169
 ref_24.c18)
      on ((EXISTS (
            select  
                subq_6.c0 as c0, 
                ref_24.c7 as c1, 
                subq_5.c2 as c2, 
                subq_5.c0 as c3, 
                ref_24.c2 as c4, 
                subq_6.c0 as c5, 
                ref_27.c2 as c6, 
                subq_6.c1 as c7, 
                ref_23.student_id2 as c8, 
                ref_27.c2 as c9, 
                (select student_id4 from students3)
                   as c10, 
                (select student_id from students)
                   as c11, 
                ref_27.c7 as c12
              from 
                jennifer_2 as ref_27
              where ref_27.c18 /
-- 477412137
 null)) 
          and (subq_5.c2 LIKE
-- 1193229728
 ref_24.c18))
  where ref_26.c4 %
-- 1774858888
 VALUES
-- 1858023856
(
      ref_24.c18)

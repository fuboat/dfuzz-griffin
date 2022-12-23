WITH 
jennifer_0 AS (select  
    subq_0.c3 as c0, 
    subq_0.c8 as c1
  from 
    (select  
          ref_0.xxxxxxxx as c0, 
          cast(coalesce(ref_1.xxxxxxxx,
            ref_1.xxxxxxxx) as TEXT) as c1, 
          ref_1.xxxxxxxx as c2, 
          ref_0.xxxxxxxx as c3, 
          RPAD
-- 212787306
(
            cast(ref_0.xxxxxxxx as TEXT),
            cast((select student_id from students)
               as INT)) as c4, 
          ref_1.xxxxxxxx as c5, 
          ref_0.xxxxxxxx as c6, 
          ref_0.xxxxxxxx as c7, 
          ref_0.xxxxxxxx as c8, 
          ref_1.xxxxxxxx as c9, 
          ref_1.xxxxxxxx as c10, 
          ref_0.xxxxxxxx as c11, 
          ref_1.xxxxxxxx as c12, 
          ref_0.xxxxxxxx as c13, 
          ref_0.xxxxxxxx as c14, 
          ref_1.xxxxxxxx as c15, 
          ref_0.xxxxxxxx as c16, 
          ref_0.xxxxxxxx as c17
        from 
          students3 as ref_0
            inner join students3 as ref_1
            on (60 <
-- 1374193635
 96)
        where EXISTS (
          select  
              ref_3.student_id as c0, 
              ref_1.xxxxxxxx as c1, 
              ref_2.student_id2 as c2, 
              ref_1.xxxxxxxx as c3
            from 
              students as ref_2
                inner join students as ref_3
                on (ref_2.student_id3 >=
-- 936679497
 ref_2.student_id3)
            where (ref_0.xxxxxxxx LIKE
-- 1652682755
 ref_1.xxxxxxxx) 
              or (ref_3.student_id2 LIKE
-- 840359045
 ref_1.xxxxxxxx))) as subq_0
  where subq_0.c4 ==
-- 1171538404
 case when ((subq_0.c4 MOD
-- 953872115
 subq_0.c4) 
          or (subq_0.c4 <=
-- 70562248
 subq_0.c4)) 
        and (subq_0.c4 <
-- 1374193635
 subq_0.c4) then (select student_id from students)
         else (select student_id from students)
         end
      ), 

jennifer_1 AS (select  
    ref_4.xxxxxxxx as c0, 
    ref_4.xxxxxxxx as c1, 
    ref_4.xxxxxxxx as c2
  from 
    students3 as ref_4
  where EXISTS (
    select  
        case when (15 LIKE
-- 840359045
 ref_4.xxxxxxxx) 
            or (ref_5.student_id2 !=
-- 518591703
 ref_5.student_id) then ref_5.student_id else ref_5.student_id end
           as c0, 
        ref_5.student_id as c1, 
        ref_5.student_id2 as c2, 
        ref_4.xxxxxxxx as c3, 
        ref_4.xxxxxxxx as c4
      from 
        students as ref_5
      where ref_4.xxxxxxxx LIKE
-- 1882987503
 ref_5.student_id2)), 

jennifer_2 AS (select  
    ref_8.student_id2 as c0, 
    ref_8.student_id3 as c1, 
    ref_7.student_id2 as c2, 
    ref_6.xxxxxxxx as c3, 
    ref_7.student_id2 as c4, 
    ref_8.student_id as c5, 
    SOUNDEX
-- 136358260
(
      cast(ref_6.xxxxxxxx as TEXT)) as c6
  from 
    students3 as ref_6
        right join students as ref_7
        on ((1<>1))
      inner join students as ref_8
      on ((ref_7.student_id LIKE
-- 512731902
 ref_7.student_id2) 
          or (ref_7.student_id2 LIKE
-- 840359045
 ref_6.xxxxxxxx))
  where ref_7.student_id2 is not NULL), 

jennifer_3 AS (select  
    ref_9.student_id2 as c0, 
    47 as c1, 
    ref_9.student_id3 as c2
  from 
    students as ref_9
  where ref_9.student_id2 <=
-- 70562248
 ref_9.student_id3), 

jennifer_4 AS (select  
    subq_1.c1 as c0, 
    subq_1.c0 as c1, 
    subq_1.c1 as c2
  from 
    (select  
          case when (ref_10.student_id MOD
-- 953872115
 ref_10.student_id) 
              and (EXISTS (
                select  
                    ref_10.student_id3 as c0, 
                    ref_11.student_id2 as c1, 
                    ref_10.student_id as c2, 
                    ref_11.student_id3 as c3, 
                    ref_10.student_id3 as c4, 
                    ref_10.student_id3 as c5, 
                    ref_11.student_id2 as c6, 
                    ref_10.student_id2 as c7, 
                    ref_10.student_id3 as c8, 
                    ref_10.student_id3 as c9, 
                    ref_11.student_id3 as c10, 
                    ref_10.student_id as c11, 
                    ref_11.student_id2 as c12, 
                    ref_11.student_id as c13, 
                    ref_11.student_id as c14, 
                    ref_11.student_id2 as c15, 
                    ref_11.student_id3 as c16
                  from 
                    students as ref_11
                  where ((cast(null as TEXT) LIKE
-- 1882987503
 ref_10.student_id) 
                      or (ref_11.student_id2 >
-- 2043228135
 ref_10.student_id3)) 
                    or ((ref_10.student_id3 >
-- 2043228135
 ref_10.student_id) 
                      and ((1=1))))) then ref_10.student_id else ref_10.student_id end
             as c0, 
          ref_10.student_id3 as c1
        from 
          students as ref_10
        where (1<>1)) as subq_1
  where case when (72 ==
-- 1171538404
 subq_1.c1) 
        or (subq_1.c0 <=
-- 70562248
 subq_1.c1) then case when (subq_1.c1 <
-- 1374193635
 subq_1.c0) 
          or (subq_1.c1 MOD
-- 953872115
 13) then subq_1.c1 else subq_1.c1 end
         else case when (subq_1.c1 <
-- 1374193635
 subq_1.c0) 
          or (subq_1.c1 MOD
-- 953872115
 13) then subq_1.c1 else subq_1.c1 end
         end
       >
-- 2043228135
 subq_1.c0), 

jennifer_5 AS (select  
    subq_2.c6 as c0, 
    subq_2.c8 as c1, 
    subq_2.c6 as c2
  from 
    (select  
          ref_12.student_id3 as c0, 
          ref_12.student_id3 as c1, 
          ref_12.student_id3 as c2, 
          ref_12.student_id3 as c3, 
          ref_12.student_id as c4, 
          ref_12.student_id3 as c5, 
          ref_12.student_id3 as c6, 
          ref_12.student_id3 as c7, 
          ref_12.student_id2 as c8
        from 
          students as ref_12
        where ref_12.student_id3 is not NULL) as subq_2
  where subq_2.c6 =
-- 769003968
 subq_2.c4)
select  
    ref_19.student_id2 as c0, 
    ref_20.c2 as c1, 
    ref_18.student_id as c2, 
    cast(coalesce(ref_13.c0,
      ref_16.student_id3) as INT) as c3, 
    ref_15.c0 as c4
  from 
    jennifer_4 as ref_13
      inner join (select  
                ref_14.c0 as c0, 
                ref_14.c6 as c1, 
                ref_14.c0 as c2, 
                (select xxxxxxxx from students3)
                   as c3
              from 
                jennifer_2 as ref_14
              where (1<>1)) as subq_3
          right join jennifer_3 as ref_15
              inner join students as ref_16
              on (ref_16.student_id2 LIKE
-- 512731902
 ref_15.c1)
            right join students as ref_17
            on (ref_15.c1 <
-- 1374193635
 ref_15.c0)
          on ((1<>1))
        inner join students as ref_18
            right join students as ref_19
            on (ref_18.student_id = ref_19.student_id )
          inner join jennifer_4 as ref_20
          on (ref_19.student_id2 >
-- 2043228135
 ref_20.c2)
        on (ref_20.c2 LIKE
-- 512731902
 ref_15.c0)
      on (ref_20.c0 >
-- 2043228135
 ref_16.student_id2)
  where ref_13.c0 <>
-- 1751794658
 ref_16.student_id2

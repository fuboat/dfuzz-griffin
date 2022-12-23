WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    case when (subq_0.c3 *
-- 2124460027
 subq_0.c2) 
        and (((subq_0.c1 is not NULL) 
            and ((subq_0.c0 <>
-- 1079945681
 subq_0.c2) 
              or (subq_0.c3 !=
-- 347924355
 subq_0.c2))) 
          and (subq_0.c2 ||
-- 459613805
 subq_0.c2)) then subq_0.c1 else subq_0.c1 end
       as c1
  from 
    (select  
          (select student_id4 from students3)
             as c0, 
          ref_1.student_id3 as c1, 
          (select xxxxxxxx from students3)
             as c2, 
          ref_2.student_id2 as c3
        from 
          students3 as ref_0
                left join students as ref_1
                on (ref_1.student_id2 is not NULL)
              right join students as ref_2
              on (ref_1.student_id3 = ref_2.student_id )
            left join students3 as ref_3
            on (ref_0.xxxxxxxx ^
-- 1201501548
 ref_3.xxxxxxxx)
        where ref_3.xxxxxxxx <>
-- 2036858009
 ref_3.xxxxxxxx) as subq_0
  where (1<>1)), 

jennifer_1 AS (select  
    subq_1.c2 as c0, 
    coalesce(ref_5.student_id4,
      subq_1.c0) as c1, 
    subq_1.c0 as c2
  from 
    (select  
            ref_4.student_id4 as c0, 
            (select student_id4 from students3)
               as c1, 
            ref_4.xxxxxxxx as c2
          from 
            students3 as ref_4
          where (ref_4.ttt OR
-- 303848381
 ref_4.ttt) 
            and (ref_4.xxxxxxxx ||
-- 459613805
 ref_4.xxxxxxxx)) as subq_1
      left join students3 as ref_5
      on ((select student_id from students)
             <>
-- 1184141656
 ref_5.ttt)
  where (subq_1.c1 AND
-- 1228986977
 ref_5.ttt) 
    or (case when ref_5.xxxxxxxx ||
-- 1898870879
 null then ref_5.ttt else ref_5.ttt end
         %
-- 799937350
 VALUES
-- 382030049
(
        subq_1.c2)))
select  
    ref_6.ttt as c0
  from 
    students3 as ref_6
        inner join jennifer_1 as ref_7
        on ((ref_6.ttt =
-- 1707132206
 ref_6.student_id4) 
            or (ref_6.ttt &
-- 920927776
 ref_6.ttt))
      right join (select  
                ref_9.xxxxxxxx as c0, 
                ref_8.c0 as c1, 
                ref_8.c0 as c2, 
                24 as c3
              from 
                jennifer_0 as ref_8
                  inner join students3 as ref_9
                  on (ref_8.c1 MOD
-- 320177687
 ref_9.ttt)
              where ref_9.ttt OR
-- 303848381
 null) as subq_2
          left join jennifer_0 as ref_10
            inner join students as ref_11
                inner join students3 as ref_12
                  left join students as ref_13
                  on ((1=1))
                on ((1<>1))
              inner join students3 as ref_14
              on (ref_13.student_id2 >
-- 987036107
 ref_14.xxxxxxxx)
            on ((1<>1))
          on (ref_11.student_id3 !=
-- 1057503615
 ref_14.ttt)
        inner join (select  
              ref_16.c0 as c0
            from 
              students as ref_15
                left join jennifer_0 as ref_16
                on (ref_16.c1 is not NULL)
            where (1=1)) as subq_3
        on (subq_2.c2 = subq_3.c0 )
      on (ref_14.ttt is not NULL)
  where (ref_11.student_id is NULL) 
    or (CEIL
-- 1928846198
(
        (select student_id from students)
          ) <=
-- 510935322
 nullif(nullif(ref_7.c2,
          ref_11.student_id),
        ref_11.student_id))

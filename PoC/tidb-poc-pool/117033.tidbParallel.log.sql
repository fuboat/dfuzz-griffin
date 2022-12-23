WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_1.c2 as c1, 
    case when subq_1.c0 <
-- 86291477
 coalesce(subq_0.c1,
          subq_0.c2) then subq_0.c0 else subq_0.c0 end
       as c2, 
    coalesce(subq_1.c1,
      case when subq_1.c1 *
-- 450511661
 subq_1.c1 then subq_1.c2 else subq_1.c2 end
        ) as c3
  from 
    (select  
            ref_2.student_id4 as c0, 
            ref_1.student_id3 as c1, 
            ref_1.student_id3 as c2, 
            ref_2.student_id4 as c3
          from 
            students as ref_0
                inner join students as ref_1
                on (ref_0.student_id >=
-- 1652682755
 null)
              left join students3 as ref_2
              on (ref_0.student_id2 |
-- 1739428453
 ref_2.xxxxxxxx)
          where (ref_2.xxxxxxxx LIKE
-- 1295807322
 ref_1.student_id2) 
            or (ref_2.ttt /
-- 773002459
 94)) as subq_0
      inner join (select  
            ref_3.xxxxxxxx as c0, 
            ref_3.xxxxxxxx as c1, 
            ref_3.xxxxxxxx as c2
          from 
            students3 as ref_3
          where ref_3.ttt is not NULL) as subq_1
      on ((subq_1.c1 %
-- 325234047
 null) 
          or (((1=1)) 
            or ((1<>1))))
  where right
-- 141217240
(
      case when subq_0.c3 is NULL then subq_1.c2 else subq_1.c2 end
        ,
      null) &
-- 914869721
 subq_1.c0), 

jennifer_1 AS (select  
    67 as c0, 
    (select student_id4 from students3)
       as c1, 
    ref_6.student_id2 as c2, 
    92 as c3, 
    (select student_id2 from students)
       as c4, 
    subq_2.c2 as c5, 
    ref_6.student_id as c6, 
    subq_2.c0 as c7
  from 
    (select  
              ref_4.student_id4 as c0, 
              ref_4.student_id4 as c1, 
              ref_4.ttt as c2
            from 
              students3 as ref_4
            where (EXISTS (
                select  
                    ref_5.student_id2 as c0, 
                    ref_4.xxxxxxxx as c1, 
                    ref_5.student_id3 as c2, 
                    ref_4.ttt as c3, 
                    ref_5.student_id as c4, 
                    ref_4.ttt as c5, 
                    ref_5.student_id as c6, 
                    ref_4.ttt as c7
                  from 
                    students as ref_5
                  where ref_4.xxxxxxxx OR
-- 457776273
 ref_5.student_id3)) 
              or ((1<>1))) as subq_2
        inner join students as ref_6
            inner join students as ref_7
              right join students as ref_8
              on (ref_7.student_id = ref_8.student_id )
            on ((ref_6.student_id3 ||
-- 459613805
 (select ttt from students3)
                    ) 
                and (null MOD
-- 2147414141
 (select ttt from students3)
                    ))
          left join (select  
                ref_9.student_id4 as c0, 
                ref_9.xxxxxxxx as c1
              from 
                students3 as ref_9
              where ref_9.student_id4 *
-- 2138692985
 (select student_id4 from students3)
                  ) as subq_3
          on (ref_7.student_id2 = subq_3.c0 )
        on ((1<>1))
      right join (select  
            ref_10.student_id3 as c0
          from 
            students as ref_10
          where (select ttt from students3)
               %
-- 493058624
 (select ttt from students3)
              ) as subq_4
      on ((1<>1))
  where subq_3.c1 <=
-- 1571002044
 VALUES
-- 1838877289
(
      subq_2.c2)), 

jennifer_2 AS (select  
    subq_5.c0 as c0, 
    subq_5.c0 as c1, 
    subq_5.c1 as c2, 
    subq_5.c0 as c3, 
    nullif(subq_5.c0,
      subq_5.c0) as c4
  from 
    (select  
          ref_11.ttt as c0, 
          ref_11.student_id4 as c1
        from 
          students3 as ref_11
        where ref_11.ttt is NULL) as subq_5
  where subq_5.c0 !=
-- 98361895
 subq_5.c0)
select  
    subq_6.c0 as c0, 
    subq_6.c0 as c1, 
    case when ref_14.c3 MOD
-- 1313402940
 ref_14.c5 then ref_14.c5 else ref_14.c5 end
       as c2, 
    ref_14.c0 as c3, 
    subq_6.c1 as c4, 
    subq_6.c4 as c5
  from 
    (select  
            ref_13.student_id2 as c0, 
            ref_13.student_id as c1, 
            ref_12.student_id3 as c2, 
            ref_12.student_id3 as c3, 
            ref_12.student_id as c4, 
            ref_12.student_id as c5
          from 
            students as ref_12
              inner join students as ref_13
              on ((select ttt from students3)
                     |
-- 193394170
 null)
          where (select xxxxxxxx from students3)
               XOR
-- 98121633
 null) as subq_6
      left join jennifer_1 as ref_14
      on (((select ttt from students3)
               LIKE
-- 668196202
 subq_6.c1) 
          and ((ref_14.c5 >
-- 401100115
 null) 
            and (subq_6.c2 >
-- 291433477
 ref_14.c5)))
  where ref_14.c3 /
-- 2030071351
 ref_14.c5

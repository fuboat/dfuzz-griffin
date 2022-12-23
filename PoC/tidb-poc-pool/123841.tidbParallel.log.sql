WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_1.c7 as c1, 
    subq_1.c4 as c2
  from 
    (select  
            ref_0.ttt as c0, 
            ref_0.student_id4 as c1, 
            ref_0.ttt as c2, 
            ref_0.student_id4 as c3
          from 
            students3 as ref_0
          where ref_0.xxxxxxxx =
-- 917679292
 ref_0.ttt) as subq_0
      left join students as ref_1
        inner join (select  
              ref_2.xxxxxxxx as c0, 
              ref_2.student_id4 as c1, 
              ref_2.student_id4 as c2, 
              ref_2.ttt as c3, 
              ref_2.xxxxxxxx as c4, 
              ref_2.xxxxxxxx as c5, 
              ref_2.ttt as c6, 
              ref_2.student_id4 as c7, 
              ref_2.ttt as c8, 
              ref_2.ttt as c9
            from 
              students3 as ref_2
            where (ref_2.xxxxxxxx &
-- 317097467
 null) 
              and (EXISTS (
                select  
                    ref_3.xxxxxxxx as c0
                  from 
                    students3 as ref_3
                  where ref_2.xxxxxxxx <=
-- 2113903881
 ref_3.student_id4))) as subq_1
        on (ref_1.student_id = subq_1.c1 )
      on (subq_0.c3 MOD
-- 2016764524
 subq_1.c8)
  where ref_1.student_id3 LIKE
-- 1407392292
 subq_1.c5), 

jennifer_1 AS (select  
    subq_2.c0 as c0, 
    (select student_id3 from students)
       as c1, 
    case when EXISTS (
        select  
            ref_7.student_id2 as c0, 
            ref_7.student_id2 as c1, 
            subq_2.c0 as c2, 
            subq_2.c0 as c3, 
            subq_2.c0 as c4, 
            ref_7.student_id3 as c5
          from 
            students as ref_6
              left join students as ref_7
              on ((select xxxxxxxx from students3)
                     <>
-- 1799878206
 (select xxxxxxxx from students3)
                    )
          where subq_2.c0 is NULL) then subq_2.c0 else subq_2.c0 end
       as c2, 
    subq_2.c0 as c3
  from 
    (select  
          ref_4.ttt as c0
        from 
          students3 as ref_4
            right join students3 as ref_5
            on (ref_5.student_id4 =
-- 846811127
 ref_5.ttt)
        where (1<>1)) as subq_2
  where (1=1))
select  
    subq_5.c2 as c0, 
    subq_4.c0 as c1, 
    subq_4.c6 as c2, 
    subq_4.c7 as c3, 
    COMPRESS
-- 724025165
(
      subq_4.c7) as c4, 
    64 as c5
  from 
    jennifer_0 as ref_8
          left join (select  
                ref_9.student_id2 as c0, 
                ref_9.student_id3 as c1, 
                ref_10.xxxxxxxx as c2, 
                ref_9.student_id as c3, 
                ref_9.student_id as c4, 
                ref_10.xxxxxxxx as c5, 
                ref_10.student_id4 as c6, 
                90 as c7
              from 
                students as ref_9
                  right join students3 as ref_10
                  on (ref_10.student_id4 |
-- 29777560
 ref_9.student_id2)
              where ref_10.student_id4 is not NULL) as subq_3
          on (ref_8.c1 = subq_3.c0 )
        inner join (select  
              ref_11.ttt as c0, 
              ref_11.student_id4 as c1, 
              ref_12.student_id4 as c2, 
              ref_12.ttt as c3, 
              ref_12.ttt as c4, 
              ref_12.student_id4 as c5, 
              ref_11.xxxxxxxx as c6, 
              ref_12.xxxxxxxx as c7
            from 
              students3 as ref_11
                left join students3 as ref_12
                on (ref_11.xxxxxxxx |
-- 629593614
 ref_12.student_id4)
            where (1=1)) as subq_4
        on (subq_3.c2 *
-- 8936987
 ref_8.c1)
      left join (select  
            ref_13.c1 as c0, 
            ref_13.c2 as c1, 
            ref_13.c2 as c2, 
            ref_13.c2 as c3, 
            ref_13.c1 as c4, 
            ref_13.c0 as c5, 
            ref_13.c1 as c6
          from 
            jennifer_1 as ref_13
          where ((ref_13.c2 is NULL) 
              and ((select xxxxxxxx from students3)
                   %
-- 511702305
 ref_13.c3)) 
            and (ref_13.c2 is not NULL)) as subq_5
      on ((subq_4.c0 ^
-- 1272796157
 subq_4.c6) 
          or ((((1=1)) 
              and (subq_3.c2 is not NULL)) 
            or (subq_5.c2 ^
-- 1272796157
 subq_3.c5)))
  where ((subq_5.c6 AND
-- 816504794
 subq_3.c2) 
      or ((1=1))) 
    or (subq_3.c5 ^
-- 2073785404
 VALUES
-- 103827878
(
        subq_5.c0))

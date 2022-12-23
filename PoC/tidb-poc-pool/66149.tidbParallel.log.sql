WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c15 as c1, 
    subq_0.c8 as c2, 
    subq_0.c12 as c3, 
    subq_0.c5 as c4
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id3 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5, 
          100 as c6, 
          ref_0.student_id as c7, 
          ref_0.student_id2 as c8, 
          ref_0.student_id3 as c9, 
          ref_0.student_id as c10, 
          ref_0.student_id3 as c11, 
          ref_0.student_id as c12, 
          ref_0.student_id2 as c13, 
          ref_0.student_id as c14, 
          ref_0.student_id2 as c15, 
          ref_0.student_id2 as c16
        from 
          students as ref_0
        where null !=
-- 2130350885
 (select student_id from students)
            ) as subq_0
  where (((null >=
-- 1576581320
 subq_0.c7) 
        and (subq_0.c0 >=
-- 71165681
 subq_0.c9)) 
      or (subq_0.c9 is not NULL)) 
    and ((subq_0.c15 LIKE
-- 1093637714
 LEAST
-- 1805389324
(
          (select ttt from students3)
            ,
          subq_0.c8)) 
      and ((EXISTS (
          select  
              ref_1.student_id as c0
            from 
              students as ref_1
            where 90 is NULL)) 
        or (((select xxxxxxxx from students3)
               OR
-- 1609432971
 subq_0.c1) 
          and ((select ttt from students3)
               =
-- 444278946
 subq_0.c10))))), 

jennifer_1 AS (select  
    ref_3.student_id as c0, 
    ref_3.student_id as c1
  from 
    (select  
            ref_2.student_id as c0, 
            ref_2.student_id2 as c1, 
            ref_2.student_id3 as c2, 
            ref_2.student_id2 as c3
          from 
            students as ref_2
          where (ref_2.student_id2 is not NULL) 
            and ((select ttt from students3)
                 AND
-- 290654882
 (select ttt from students3)
                )) as subq_1
      left join students as ref_3
      on (subq_1.c1 = ref_3.student_id )
  where coalesce((select xxxxxxxx from students3)
        ,
      (select xxxxxxxx from students3)
        ) ^
-- 427338994
 (select ttt from students3)
      ), 

jennifer_2 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2
  from 
    (select  
          ref_4.ttt as c0
        from 
          students3 as ref_4
            right join students3 as ref_5
            on ((select xxxxxxxx from students3)
                   ^
-- 43197412
 ref_4.student_id4)
        where ((null AND
-- 290654882
 ref_5.ttt) 
            and ((ref_5.ttt OR
-- 1188287638
 ref_5.student_id4) 
              or (ref_4.student_id4 <=
-- 1483200960
 ref_5.ttt))) 
          and ((EXISTS (
              select  
                  ref_6.student_id as c0, 
                  ref_5.ttt as c1, 
                  ref_6.student_id2 as c2
                from 
                  students as ref_6
                where (ref_4.xxxxxxxx /
-- 2067326126
 (select xxxxxxxx from students3)
                      ) 
                  and (ref_5.student_id4 <=
-- 1483200960
 ref_5.ttt))) 
            or (ref_4.ttt AND
-- 1299009490
 ref_5.xxxxxxxx))) as subq_2
  where (select xxxxxxxx from students3)
       AND
-- 2012418362
 case when subq_2.c0 !=
-- 788193961
 subq_2.c0 then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ), 

jennifer_3 AS (select  
    ref_7.student_id2 as c0, 
    ref_7.student_id3 as c1, 
    (select student_id2 from students)
       as c2, 
    ref_7.student_id2 as c3
  from 
    students as ref_7
  where bit_length
-- 748154826
(
      (select xxxxxxxx from students3)
        ) is not NULL), 

jennifer_4 AS (select  
    (select student_id4 from students3)
       as c0, 
    subq_3.c4 as c1, 
    subq_3.c7 as c2, 
    subq_3.c1 as c3, 
    89 as c4, 
    subq_3.c3 as c5, 
    subq_3.c3 as c6
  from 
    (select  
          ref_8.xxxxxxxx as c0, 
          ref_9.student_id4 as c1, 
          ref_9.student_id4 as c2, 
          ref_8.student_id4 as c3, 
          ref_8.xxxxxxxx as c4, 
          8 as c5, 
          ref_8.ttt as c6, 
          (select student_id3 from students)
             as c7, 
          ref_10.student_id as c8
        from 
          students3 as ref_8
            inner join students3 as ref_9
              left join students as ref_10
              on ((1<>1))
            on (ref_8.student_id4 = ref_10.student_id )
        where (1<>1)) as subq_3
  where subq_3.c6 XOR
-- 1720746506
 subq_3.c4), 

jennifer_5 AS (select  
    ref_11.student_id4 as c0, 
    (select xxxxxxxx from students3)
       as c1, 
    ref_11.ttt as c2, 
    ref_11.student_id4 as c3, 
    ref_11.ttt as c4
  from 
    students3 as ref_11
  where ref_11.xxxxxxxx ||
-- 1168979305
 ref_11.ttt)
select  
    subq_4.c0 as c0, 
    subq_4.c0 as c1, 
    subq_5.c7 as c2, 
    subq_5.c10 as c3, 
    subq_4.c0 as c4, 
    subq_5.c5 as c5, 
    4 as c6, 
    subq_4.c0 as c7, 
    subq_4.c0 as c8, 
    subq_4.c0 as c9, 
    78 as c10, 
    subq_4.c0 as c11, 
    LEAST
-- 972751856
(
      subq_5.c8,
      subq_5.c1) as c12, 
    22 as c13
  from 
    (select  
            ref_12.c3 as c0
          from 
            jennifer_0 as ref_12
          where (((EXISTS (
                  select  
                      (select student_id from students)
                         as c0, 
                      ref_12.c1 as c1, 
                      ref_12.c3 as c2, 
                      ref_13.c0 as c3, 
                      ref_13.c0 as c4, 
                      ref_12.c2 as c5
                    from 
                      jennifer_4 as ref_13
                    where ref_13.c2 >
-- 1839218782
 null)) 
                or ((select ttt from students3)
                     MOD
-- 639614522
 null)) 
              or (null >
-- 235979441
 72)) 
            or (ref_12.c2 >=
-- 1497503432
 null)) as subq_4
      left join (select  
            ref_16.c3 as c0, 
            ref_15.student_id4 as c1, 
            ref_16.c0 as c2, 
            ref_15.xxxxxxxx as c3, 
            ref_16.c0 as c4, 
            ref_15.student_id4 as c5, 
            ref_16.c1 as c6, 
            ref_14.c1 as c7, 
            ref_15.student_id4 as c8, 
            ref_14.c4 as c9, 
            ref_15.ttt as c10
          from 
            jennifer_5 as ref_14
                right join students3 as ref_15
                on (ref_14.c3 &&
-- 1603237856
 ref_15.student_id4)
              left join jennifer_0 as ref_16
              on (ref_15.xxxxxxxx is NULL)
          where ref_14.c0 >=
-- 445662599
 ref_14.c2) as subq_5
      on (subq_5.c2 !=
-- 547305418
 subq_5.c0)
  where subq_5.c6 ||
-- 425394034
 VALUES
-- 655911703
(
      subq_5.c7)

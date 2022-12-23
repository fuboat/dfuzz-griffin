WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0, 
    case when ref_0.student_id3 is not NULL then ref_0.student_id3 else ref_0.student_id3 end
       as c1, 
    ref_0.student_id3 as c2
  from 
    students as ref_0
  where (ref_0.student_id2 is not NULL) 
    or ((1<>1))), 

jennifer_1 AS (select  
    ref_1.xxxxxxxx as c0, 
    ref_1.student_id4 as c1, 
    ref_1.ttt as c2, 
    ref_1.ttt as c3, 
    ref_1.student_id4 as c4, 
    ref_1.xxxxxxxx as c5, 
    ref_1.ttt as c6, 
    ref_1.ttt as c7, 
    ref_1.ttt as c8, 
    ref_1.student_id4 as c9, 
    ref_1.student_id4 as c10, 
    52 as c11, 
    ref_1.ttt as c12
  from 
    students3 as ref_1
  where ref_1.student_id4 ||
-- 729983394
 ref_1.xxxxxxxx), 

jennifer_2 AS (select distinct 
    subq_0.c4 as c0, 
    (select student_id from students)
       as c1, 
    subq_0.c4 as c2, 
    subq_0.c3 as c3, 
    subq_0.c3 as c4, 
    subq_0.c1 as c5
  from 
    (select  
          ref_2.student_id4 as c0, 
          11 as c1, 
          ref_2.student_id4 as c2, 
          ref_2.ttt as c3, 
          ref_2.xxxxxxxx as c4
        from 
          students3 as ref_2
        where ref_2.xxxxxxxx is NULL) as subq_0
  where subq_0.c3 %
-- 1934946106
 subq_0.c1), 

jennifer_3 AS (select  
    ref_14.student_id2 as c0, 
    12 as c1, 
    (select xxxxxxxx from students3)
       as c2, 
    ref_13.student_id as c3, 
    nullif(ref_10.student_id3,
      (select student_id4 from students3)
        ) as c4, 
    ref_8.student_id3 as c5, 
    case when (select xxxxxxxx from students3)
           /
-- 1600371097
 ref_11.xxxxxxxx then 73 else 73 end
       as c6, 
    case when ref_3.ttt >=
-- 1021995857
 ref_11.ttt then nullif(ref_13.student_id,
        subq_1.c5) else nullif(ref_13.student_id,
        subq_1.c5) end
       as c7, 
    ref_11.xxxxxxxx as c8, 
    ref_11.xxxxxxxx as c9, 
    ref_3.student_id4 as c10, 
    ref_15.xxxxxxxx as c11, 
    ref_11.ttt as c12, 
    ref_3.student_id4 as c13, 
    case when ref_14.student_id XOR
-- 1694518525
 ref_9.xxxxxxxx then ref_16.ttt else ref_16.ttt end
       as c14, 
    ref_11.xxxxxxxx as c15
  from 
    students3 as ref_3
        left join (select  
              ref_6.student_id3 as c0, 
              ref_6.student_id2 as c1, 
              ref_4.student_id as c2, 
              ref_4.student_id3 as c3, 
              ref_6.student_id2 as c4, 
              ref_4.student_id3 as c5, 
              ref_4.student_id3 as c6, 
              ref_4.student_id as c7, 
              ref_4.student_id3 as c8
            from 
              students as ref_4
                right join students as ref_5
                  inner join students as ref_6
                  on (ref_5.student_id = ref_6.student_id )
                on ((ref_6.student_id XOR
-- 1694518525
 (select xxxxxxxx from students3)
                        ) 
                    or ((select xxxxxxxx from students3)
                         !=
-- 1453801203
 (select ttt from students3)
                        ))
            where (1<>1)) as subq_1
        on (ref_3.ttt is not NULL)
      inner join (select  
                ref_7.student_id4 as c0
              from 
                students3 as ref_7
              where ref_7.student_id4 <
-- 256004034
 (select student_id4 from students3)
                  ) as subq_2
          inner join students as ref_8
            inner join students3 as ref_9
            on (ref_8.student_id3 = ref_9.student_id4 )
          on (subq_2.c0 %
-- 177149193
 ref_9.xxxxxxxx)
        right join students as ref_10
          right join students3 as ref_11
            inner join students as ref_12
                right join students as ref_13
                on (ref_13.student_id >=
-- 718004486
 (select ttt from students3)
                      )
              inner join students as ref_14
                inner join students3 as ref_15
                  right join students3 as ref_16
                  on (ref_16.ttt *
-- 2120757938
 ref_15.ttt)
                on ((1=1))
              on (ref_15.xxxxxxxx <=
-- 2047802363
 ref_15.student_id4)
            on (null |
-- 1045280395
 ref_14.student_id)
          on ((1=1))
        on (ref_9.xxxxxxxx ||
-- 572515463
 ref_12.student_id)
      on (ref_9.xxxxxxxx ||
-- 572515463
 ref_14.student_id2)
  where ref_3.ttt AND
-- 1131915331
 ref_15.ttt), 

jennifer_4 AS (select  
    nullif(ref_17.student_id,
      ref_17.student_id2) as c0, 
    ref_17.student_id2 as c1, 
    ref_17.student_id as c2
  from 
    students as ref_17
  where (select ttt from students3)
       AND
-- 809044911
 6), 

jennifer_5 AS (select  
    subq_3.c0 as c0, 
    case when (select ttt from students3)
           |
-- 408461159
 subq_3.c0 then subq_3.c0 else subq_3.c0 end
       as c1, 
    subq_3.c0 as c2, 
    subq_3.c0 as c3, 
    subq_3.c0 as c4, 
    subq_3.c0 as c5, 
    subq_3.c0 as c6, 
    subq_3.c0 as c7, 
    subq_3.c0 as c8
  from 
    (select  
          ref_18.ttt as c0
        from 
          students3 as ref_18
        where EXISTS (
          select  
              ref_20.student_id3 as c0, 
              ref_19.student_id as c1, 
              ref_21.ttt as c2, 
              ref_19.student_id3 as c3, 
              ref_18.xxxxxxxx as c4, 
              (select student_id2 from students)
                 as c5, 
              72 as c6
            from 
              students as ref_19
                  left join students as ref_20
                  on (ref_19.student_id2 = ref_20.student_id )
                inner join students3 as ref_21
                on (ref_18.ttt >=
-- 1066926180
 ref_18.xxxxxxxx)
            where ref_21.ttt %
-- 1788335888
 ref_18.ttt)) as subq_3
  where subq_3.c0 is not NULL)
select  
    ref_22.c7 as c0, 
    ref_22.c14 as c1, 
    case when ref_22.c14 <
-- 1313365118
 ref_22.c2 then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       as c2, 
    ref_22.c12 as c3, 
    ref_22.c13 as c4, 
    (select student_id4 from students3)
       as c5, 
    coalesce(ref_22.c4,
      ref_22.c5) as c6, 
    ref_22.c7 as c7, 
    ref_22.c14 as c8, 
    ref_22.c8 as c9, 
    ref_22.c4 as c10, 
    ref_22.c9 as c11
  from 
    jennifer_3 as ref_22
  where (((ref_22.c7 &
-- 1807181353
 ref_22.c11) 
        or (ref_22.c10 <>
-- 2004850422
 ref_22.c14)) 
      and ((case when ref_22.c14 AND
-- 809044911
 ref_22.c7 then ref_22.c14 else ref_22.c14 end
             %
-- 1934946106
 ref_22.c1) 
        and (ref_22.c0 &
-- 1807181353
 VALUES
-- 806465268
(
            ref_22.c14)))) 
    or ((ref_22.c1 OR
-- 7297277
 ASCII
-- 1690915487
(
          ref_22.c8)) 
      and ((1<>1)))

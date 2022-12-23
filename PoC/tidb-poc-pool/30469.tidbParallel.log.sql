WITH 
jennifer_0 AS (select  
    subq_1.c0 as c0, 
    coalesce(subq_1.c0,
      subq_1.c0) as c1
  from 
    (select  
          left
-- 1261760404
(
            subq_0.c3,
            null) as c0, 
          subq_0.c6 as c1
        from 
          (select  
                ref_0.student_id3 as c0, 
                ref_0.student_id3 as c1, 
                ref_0.student_id2 as c2, 
                ref_0.student_id2 as c3, 
                ref_0.student_id as c4, 
                ref_0.student_id2 as c5, 
                ref_0.student_id as c6, 
                ref_0.student_id3 as c7
              from 
                students as ref_0
              where (select ttt from students3)
                   >
-- 517681212
 (select xxxxxxxx from students3)
                  ) as subq_0
        where null LIKE
-- 812227480
 null) as subq_1
  where subq_1.c1 %
-- 1448060565
 coalesce(case when subq_1.c1 ^
-- 632980728
 null then case when ((((1<>1)) 
                and (subq_1.c0 is NULL)) 
              and (((select ttt from students3)
                     ^
-- 257598665
 subq_1.c1) 
                or ((subq_1.c1 is NULL) 
                  or (subq_1.c1 *
-- 518469860
 subq_1.c1)))) 
            and (EXISTS (
              select  
                  subq_1.c0 as c0, 
                  ref_1.student_id4 as c1
                from 
                  students3 as ref_1
                where ref_1.xxxxxxxx >=
-- 1305848241
 ref_1.ttt)) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when ((((1<>1)) 
                and (subq_1.c0 is NULL)) 
              and (((select ttt from students3)
                     ^
-- 257598665
 subq_1.c1) 
                or ((subq_1.c1 is NULL) 
                  or (subq_1.c1 *
-- 518469860
 subq_1.c1)))) 
            and (EXISTS (
              select  
                  subq_1.c0 as c0, 
                  ref_1.student_id4 as c1
                from 
                  students3 as ref_1
                where ref_1.xxxxxxxx >=
-- 1305848241
 ref_1.ttt)) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
        ,
      degrees
-- 157009724
(
        null))), 

jennifer_1 AS (select  
    ref_4.ttt as c0
  from 
    students as ref_2
          right join students3 as ref_3
            left join students3 as ref_4
            on (ref_4.ttt is NULL)
          on (ref_2.student_id3 = ref_4.student_id4 )
        left join students as ref_5
            right join students3 as ref_6
            on (((ref_5.student_id3 !=
-- 53317118
 ref_6.ttt) 
                  and ((ref_6.ttt /
-- 718985732
 ref_6.xxxxxxxx) 
                    or (ref_6.xxxxxxxx OR
-- 288146550
 ref_6.xxxxxxxx))) 
                or ((1<>1)))
          left join students3 as ref_7
          on (ref_7.xxxxxxxx *
-- 1459165935
 ref_7.ttt)
        on (ref_2.student_id3 is not NULL)
      inner join (select  
            ref_8.student_id2 as c0, 
            ref_9.student_id4 as c1, 
            ref_8.student_id3 as c2
          from 
            students as ref_8
              right join students3 as ref_9
              on (ref_8.student_id2 = ref_9.student_id4 )
          where EXISTS (
            select  
                ref_10.student_id4 as c0
              from 
                students3 as ref_10
              where ref_10.student_id4 is NULL)) as subq_2
      on (atan
-- 1171522923
(
            null) is not NULL)
  where ref_6.xxxxxxxx &
-- 660527618
 ref_4.xxxxxxxx), 

jennifer_2 AS (select  
    subq_3.c3 as c0
  from 
    (select  
            ref_11.student_id2 as c0, 
            93 as c1, 
            (select ttt from students3)
               as c2, 
            ref_11.student_id2 as c3, 
            (select student_id4 from students3)
               as c4, 
            ref_11.student_id2 as c5
          from 
            students as ref_11
          where (1<>1)) as subq_3
      inner join (select  
            ref_12.student_id4 as c0, 
            ref_13.student_id2 as c1, 
            ref_12.ttt as c2
          from 
            students3 as ref_12
              left join students as ref_13
                left join students3 as ref_14
                on (ref_13.student_id3 = ref_14.student_id4 )
              on ((1=1))
          where (1=1)) as subq_4
      on ((select student_id from students)
             is not NULL)
  where (1=1))
select  
    subq_5.c1 as c0, 
    subq_5.c0 as c1, 
    subq_5.c2 as c2, 
    subq_5.c1 as c3, 
    subq_5.c2 as c4, 
    subq_5.c1 as c5, 
    case when subq_5.c2 <=
-- 283822651
 case when (select xxxxxxxx from students3)
               !=
-- 2051904706
 subq_5.c0 then coalesce((select student_id4 from students3)
              ,
            (select student_id4 from students3)
              ) else coalesce((select student_id4 from students3)
              ,
            (select student_id4 from students3)
              ) end
           then subq_5.c2 else subq_5.c2 end
       as c6, 
    subq_5.c1 as c7, 
    subq_5.c0 as c8, 
    subq_5.c0 as c9, 
    subq_5.c1 as c10, 
    subq_5.c1 as c11, 
    subq_5.c1 as c12, 
    subq_5.c2 as c13, 
    (select student_id2 from students)
       as c14
  from 
    (select  
          ref_15.c0 as c0, 
          ref_15.c0 as c1, 
          ref_15.c0 as c2
        from 
          jennifer_1 as ref_15
        where null >=
-- 1305848241
 ref_15.c0) as subq_5
  where (case when (null *
-- 1459165935
 subq_5.c1) 
          or ((null &
-- 1774858888
 42) 
            and ((((subq_5.c1 is not NULL) 
                  or (null <
-- 587705767
 32)) 
                and (EXISTS (
                  select  
                      subq_5.c1 as c0
                    from 
                      students3 as ref_16
                    where subq_5.c2 >=
-- 641900527
 subq_5.c0))) 
              and (33 ^
-- 711143892
 (select student_id from students)
                  ))) then coalesce(INTERVAL
-- 899378736
(
            85,
            49),
          (select xxxxxxxx from students3)
            ) else coalesce(INTERVAL
-- 899378736
(
            85,
            49),
          (select xxxxxxxx from students3)
            ) end
         &&
-- 1166321597
 case when 53 ^
-- 963614831
 subq_5.c2 then VALUES
-- 875635090
(
          subq_5.c0) else VALUES
-- 875635090
(
          subq_5.c0) end
        ) 
    and ((select xxxxxxxx from students3)
         LIKE
-- 991571080
 round
-- 554708174
(
        case when (select xxxxxxxx from students3)
               /
-- 1573951141
 94 then (select student_id from students)
             else (select student_id from students)
             end
          ,
        subq_5.c1))

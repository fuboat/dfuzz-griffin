WITH 
jennifer_0 AS (select  
    ref_5.student_id4 as c0, 
    subq_0.c0 as c1, 
    ref_5.student_id4 as c2, 
    (select student_id2 from students)
       as c3, 
    (select xxxxxxxx from students3)
       as c4, 
    ref_6.student_id2 as c5
  from 
    (select  
              ref_1.student_id as c0
            from 
              students3 as ref_0
                inner join students as ref_1
                on (ref_0.xxxxxxxx <
-- 2045165483
 ref_1.student_id3)
            where (ref_0.xxxxxxxx OR
-- 314760620
 ref_0.ttt) 
              and (ref_1.student_id3 ^
-- 1518390646
 ref_1.student_id2)) as subq_0
        inner join students3 as ref_2
          inner join students3 as ref_3
            inner join students3 as ref_4
            on (ref_4.student_id4 is not NULL)
          on ((1<>1))
        on (ref_2.student_id4 <
-- 1316840588
 ref_3.xxxxxxxx)
      inner join students3 as ref_5
        inner join students as ref_6
        on ((select ttt from students3)
               <=
-- 157840563
 ref_6.student_id3)
      on (EXISTS (
          select  
              ref_4.xxxxxxxx as c0, 
              ref_5.ttt as c1, 
              subq_0.c0 as c2, 
              ref_6.student_id as c3, 
              subq_0.c0 as c4
            from 
              students3 as ref_7
            where (1<>1)))
  where (1<>1)), 

jennifer_1 AS (select  
    subq_3.c1 as c0, 
    ref_10.student_id4 as c1, 
    subq_4.c0 as c2, 
    case when subq_1.c0 ||
-- 863855284
 (select student_id4 from students3)
           then subq_1.c4 else subq_1.c4 end
       as c3
  from 
    (select  
              ref_8.student_id4 as c0, 
              ref_8.xxxxxxxx as c1, 
              ref_8.xxxxxxxx as c2, 
              ref_8.xxxxxxxx as c3, 
              ref_8.student_id4 as c4
            from 
              students3 as ref_8
            where ref_8.ttt &
-- 204439060
 ref_8.ttt) as subq_1
        right join (select  
              ref_9.student_id2 as c0, 
              ref_9.student_id as c1, 
              ref_9.student_id2 as c2, 
              ref_9.student_id as c3, 
              ref_9.student_id3 as c4, 
              ref_9.student_id3 as c5, 
              ref_9.student_id2 as c6, 
              ref_9.student_id as c7, 
              ref_9.student_id as c8, 
              ref_9.student_id3 as c9
            from 
              students as ref_9
            where ((1=1)) 
              and (ref_9.student_id is not NULL)) as subq_2
        on ((subq_1.c4 ||
-- 1051185046
 null) 
            or ((1=1)))
      right join students3 as ref_10
              inner join students as ref_11
              on (ref_10.ttt >=
-- 1556658347
 ref_10.xxxxxxxx)
            right join students3 as ref_12
            on (ref_12.xxxxxxxx &&
-- 376358898
 ref_12.ttt)
          inner join (select  
                ref_13.xxxxxxxx as c0, 
                ref_13.ttt as c1, 
                ref_13.ttt as c2
              from 
                students3 as ref_13
              where ref_13.student_id4 &
-- 176928911
 ref_13.ttt) as subq_3
          on ((subq_3.c0 &
-- 526055435
 subq_3.c2) 
              or ((1<>1)))
        left join students3 as ref_14
          inner join (select  
                ref_15.student_id4 as c0, 
                ref_15.student_id4 as c1, 
                ref_15.ttt as c2, 
                ref_15.ttt as c3
              from 
                students3 as ref_15
              where ref_15.xxxxxxxx /
-- 356314592
 ref_15.student_id4) as subq_4
          on (ref_14.ttt = subq_4.c2 )
        on (ref_11.student_id = ref_14.student_id4 )
      on (ref_10.xxxxxxxx AND
-- 330588736
 ref_10.ttt)
  where case when (1<>1) then subq_3.c2 else subq_3.c2 end
       ||
-- 404726037
 case when ((ref_11.student_id2 OR
-- 1336573917
 subq_1.c2) 
          or (subq_4.c2 OR
-- 1273707662
 ref_12.ttt)) 
        or (((1<>1)) 
          or ((subq_3.c0 >
-- 78804478
 subq_1.c2) 
            or (EXISTS (
              select  
                  ref_12.ttt as c0, 
                  ref_10.student_id4 as c1, 
                  subq_4.c3 as c2, 
                  subq_1.c4 as c3, 
                  ref_14.xxxxxxxx as c4, 
                  subq_2.c7 as c5, 
                  ref_12.ttt as c6, 
                  ref_14.student_id4 as c7, 
                  subq_4.c0 as c8
                from 
                  students3 as ref_16
                where (1<>1))))) then VALUES
-- 1499833713
(
        subq_2.c1) else VALUES
-- 1499833713
(
        subq_2.c1) end
      )
select  
    subq_5.c1 as c0, 
    case when (select student_id4 from students3)
           |
-- 484763967
 (select ttt from students3)
           then subq_5.c3 else subq_5.c3 end
       as c1, 
    subq_5.c1 as c2
  from 
    (select  
          ref_18.student_id3 as c0, 
          ref_17.c2 as c1, 
          ref_21.student_id as c2, 
          ref_20.xxxxxxxx as c3
        from 
          jennifer_0 as ref_17
              right join students as ref_18
                  right join jennifer_1 as ref_19
                  on (ref_18.student_id &
-- 176928911
 ref_19.c0)
                left join students3 as ref_20
                on (ref_18.student_id LIKE
-- 842217685
 ref_18.student_id)
              on (ref_17.c4 = ref_20.xxxxxxxx )
            left join students as ref_21
            on ((ref_19.c0 <
-- 441190821
 ref_20.ttt) 
                or (ref_20.ttt is not NULL))
        where ref_18.student_id =
-- 2020909913
 ref_21.student_id2) as subq_5
  where nullif(case when subq_5.c3 LIKE
-- 2126925575
 subq_5.c3 then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      (select ttt from students3)
        ) >=
-- 2123100731
 subq_5.c0
